<#ftl output_format="plainText">
<#--
  AskChief executeActions email (plain text). Mirrors html/executeActions.ftl:
  INVITE wording only when the user has the askchief_invite_company attribute
  and the only action is UPDATE_PASSWORD; NEUTRAL otherwise. Wording lives in
  messages/messages_en.properties. Does not import template.ftl.
-->
<#assign requiredActionsText><#if requiredActions??><#list requiredActions><#items as reqActionItem>${msg("requiredAction.${reqActionItem}")}<#sep>, </#items></#list></#if></#assign>
<#assign inviteCompany = ((user.attributes["askchief_invite_company"])!"")?trim>
<#assign onlyPassword = (requiredActions?? && requiredActions?size == 1 && requiredActions[0] == "UPDATE_PASSWORD")>
<#assign isInvite = (inviteCompany?has_content && onlyPassword)>
<#assign firstName = ((user.firstName)!"")?trim>
<#assign expiry = linkExpirationFormatter(linkExpiration)>
<#if firstName?has_content>${msg("askchiefActionsGreeting", firstName)}<#else>${msg("askchiefActionsGreetingNoName")}</#if>

<#if isInvite>
${msg("askchiefInviteIntro", inviteCompany)}

${msg("askchiefInviteNextTitle")}:
1. ${msg("askchiefInviteNextStep1")}
2. ${msg("askchiefInviteNextStep2")}

${msg("askchiefActionsButtonPassword")}:
${link}

${msg("askchiefInviteExpiry", expiry)}

${msg("askchiefInviteUnexpected")}
<#elseif onlyPassword>
${msg("askchiefAccountIntroPassword")}

${msg("askchiefActionsButtonPassword")}:
${link}

${msg("askchiefActionsExpiry", expiry)}

${msg("askchiefAccountUnexpected")}
<#else>
${msg("askchiefAccountIntroOther", requiredActionsText)}

${msg("askchiefActionsButtonOther")}:
${link}

${msg("askchiefActionsExpiry", expiry)}

${msg("askchiefAccountUnexpected")}
</#if>

${msg("askchiefActionsSignOff")}

${msg("askchiefActionsSupport", msg("askchiefSupportEmail"))}
