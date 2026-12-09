package com.lateralus.theme;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.InputStream;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.Properties;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.junit.jupiter.api.Test;

/**
 * The askchief email theme may change the executeActions email and nothing
 * else: every other email must stay Keycloak stock once the realm uses it.
 * So it may hold only these four files (no template.ftl, no other email), and
 * its messages may define only executeActions* keys (stock, read only by
 * executeActions) and askchief* keys (ours; no stock template reads them).
 * Runs on `mvn package`, against the resources that go into the JAR.
 */
class AskchiefEmailThemeScopeTest {

    private static final String ROOT = "/theme/askchief/email";

    private static final Set<String> ALLOWED_FILES = Set.of(
            "theme.properties",
            "messages/messages_en.properties",
            "html/executeActions.ftl",
            "text/executeActions.ftl");

    private static Path root() throws Exception {
        URL url = AskchiefEmailThemeScopeTest.class.getResource(ROOT + "/theme.properties");
        assertNotNull(url, "theme/askchief/email/theme.properties is missing");
        return Paths.get(url.toURI()).getParent();
    }

    @Test
    void holdsOnlyTheExecuteActionsFiles() throws Exception {
        Path root = root();
        Set<String> files;
        try (Stream<Path> walk = Files.walk(root)) {
            files = walk.filter(Files::isRegularFile)
                    .map(p -> root.relativize(p).toString().replace(java.io.File.separatorChar, '/'))
                    .collect(Collectors.toCollection(TreeSet::new));
        }
        assertEquals(new TreeSet<>(ALLOWED_FILES), files,
                "theme/askchief/email may hold only " + new TreeSet<>(ALLOWED_FILES)
                        + ": any other template (template.ftl included) changes an email that must stay stock");
    }

    @Test
    void definesOnlyExecuteActionsAndAskchiefKeys() throws Exception {
        Properties messages = new Properties();
        try (InputStream in = AskchiefEmailThemeScopeTest.class
                .getResourceAsStream(ROOT + "/messages/messages_en.properties")) {
            assertNotNull(in, "messages/messages_en.properties is missing");
            messages.load(in);
        }
        List<String> stray = messages.stringPropertyNames().stream()
                .filter(k -> !k.startsWith("askchief") && !k.startsWith("executeActions"))
                .sorted()
                .collect(Collectors.toList());
        assertTrue(stray.isEmpty(),
                "keys other than askchief* / executeActions* would change other stock emails: " + stray);
    }
}
