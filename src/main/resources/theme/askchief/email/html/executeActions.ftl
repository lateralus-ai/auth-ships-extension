<#--
  AskChief executeActions email (HTML).

  Self-contained on purpose: it does not import template.ftl, so the shared
  wrapper every other email uses stays Keycloak stock. All wording is in
  messages/messages_en.properties.

  Two variants (see messages_en.properties):
  - INVITE when the user has the askchief_invite_company attribute (the AskChief
    app sets it to the company name when it invites a new company's admin) AND
    the only action asked for is UPDATE_PASSWORD. A team member the admin added
    during onboarding also carries askchief_invite_role = "member" and, when
    known, askchief_invited_by (the admin's name): they get the MEMBER wording
    of the intro and next steps ("<who> has added you to <company>") instead of
    "set up <company>";
  - NEUTRAL otherwise, so an email sent from the Keycloak console never says
    "welcome".

  Context used (Keycloak 26 FreeMarkerEmailTemplateProvider): link,
  linkExpiration, linkExpirationFormatter, requiredActions, user (ProfileBean:
  firstName, attributes = first value of each attribute), properties (this
  theme's theme.properties), msg.
-->
<#outputformat "plainText">
<#assign requiredActionsText><#if requiredActions??><#list requiredActions><#items as reqActionItem>${msg("requiredAction.${reqActionItem}")}<#sep>, </#sep></#items></#list></#if></#assign>
</#outputformat>
<#assign inviteCompany = ((user.attributes["askchief_invite_company"])!"")?trim>
<#assign onlyPassword = (requiredActions?? && requiredActions?size == 1 && requiredActions[0] == "UPDATE_PASSWORD")>
<#assign isInvite = (inviteCompany?has_content && onlyPassword)>
<#assign isMember = (isInvite && ((user.attributes["askchief_invite_role"])!"")?trim == "member")>
<#assign invitedBy = ((user.attributes["askchief_invited_by"])!"")?trim>
<#assign firstName = ((user.firstName)!"")?trim>
<#assign expiry = linkExpirationFormatter(linkExpiration)>
<#assign logoUrl = ((properties.askchiefEmailLogoUrl)!"")?trim>
<#if isMember>
  <#assign preheader = invitedBy?has_content?then(msg("askchiefMemberPreheader", inviteCompany, invitedBy), msg("askchiefMemberPreheaderNoName", inviteCompany))>
  <#assign heading = msg("askchiefInviteHeading")>
  <#assign button = msg("askchiefActionsButtonPassword")>
<#elseif isInvite>
  <#assign preheader = msg("askchiefInvitePreheader", inviteCompany)>
  <#assign heading = msg("askchiefInviteHeading")>
  <#assign button = msg("askchiefActionsButtonPassword")>
<#elseif onlyPassword>
  <#assign preheader = msg("askchiefAccountPreheader")>
  <#assign heading = msg("askchiefAccountHeadingPassword")>
  <#assign button = msg("askchiefActionsButtonPassword")>
<#else>
  <#assign preheader = msg("askchiefAccountPreheaderOther")>
  <#assign heading = msg("askchiefAccountHeadingOther")>
  <#assign button = msg("askchiefActionsButtonOther")>
</#if>
<#assign font = "Arial, Helvetica, sans-serif">
<#assign pStyle = "margin:0 0 16px 0;font-family:${font};font-size:16px;line-height:24px;color:#1a1a1a;">
<#assign smallStyle = "margin:0 0 12px 0;font-family:${font};font-size:14px;line-height:20px;color:#6b6a66;">
<!DOCTYPE html>
<html lang="en">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="x-apple-disable-message-reformatting">
<title>${msg("executeActionsSubject")}</title>
</head>
<body style="margin:0;padding:0;background-color:#f4f2ea;">
<div style="display:none;max-height:0;overflow:hidden;mso-hide:all;font-size:1px;line-height:1px;color:#f4f2ea;opacity:0;">${preheader}</div>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#f4f2ea;">
  <tr>
    <td align="center" style="padding:32px 16px;">
      <table role="presentation" width="560" cellpadding="0" cellspacing="0" border="0" style="width:100%;max-width:560px;">
        <tr>
          <td align="left" style="padding:0 8px 20px 8px;">
            <#if logoUrl?has_content>
            <img src="${logoUrl}" width="141" alt="AskChief" style="display:block;border:0;outline:none;text-decoration:none;height:auto;">
            <#else>
            <span style="font-family:${font};font-size:22px;line-height:28px;font-weight:bold;color:#1a1a1a;letter-spacing:-0.01em;">AskChief</span>
            </#if>
          </td>
        </tr>
        <tr>
          <td style="background-color:#ffffff;border:1px solid #e5e2d8;border-radius:8px;padding:32px;">
            <h1 style="margin:0 0 20px 0;font-family:${font};font-size:22px;line-height:28px;font-weight:bold;color:#1a1a1a;">${heading}</h1>
            <p style="${pStyle}"><#if firstName?has_content>${msg("askchiefActionsGreeting", firstName)}<#else>${msg("askchiefActionsGreetingNoName")}</#if></p>
            <#if isInvite>
            <p style="${pStyle}"><#if isMember><#if invitedBy?has_content>${msg("askchiefMemberIntro", inviteCompany, invitedBy)}<#else>${msg("askchiefMemberIntroNoName", inviteCompany)}</#if><#else>${msg("askchiefInviteIntro", inviteCompany)}</#if></p>
            <p style="margin:0 0 8px 0;font-family:${font};font-size:16px;line-height:24px;font-weight:bold;color:#1a1a1a;">${msg("askchiefInviteNextTitle")}</p>
            <table role="presentation" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 24px 0;">
              <tr>
                <td valign="top" style="padding:0 8px 8px 0;font-family:${font};font-size:16px;line-height:24px;color:#1a1a1a;">1.</td>
                <td valign="top" style="padding:0 0 8px 0;font-family:${font};font-size:16px;line-height:24px;color:#1a1a1a;"><#if isMember>${msg("askchiefMemberNextStep1")}<#else>${msg("askchiefInviteNextStep1")}</#if></td>
              </tr>
              <tr>
                <td valign="top" style="padding:0 8px 0 0;font-family:${font};font-size:16px;line-height:24px;color:#1a1a1a;">2.</td>
                <td valign="top" style="padding:0;font-family:${font};font-size:16px;line-height:24px;color:#1a1a1a;"><#if isMember>${msg("askchiefMemberNextStep2")}<#else>${msg("askchiefInviteNextStep2")}</#if></td>
              </tr>
            </table>
            <#elseif onlyPassword>
            <p style="margin:0 0 24px 0;font-family:${font};font-size:16px;line-height:24px;color:#1a1a1a;">${msg("askchiefAccountIntroPassword")}</p>
            <#else>
            <p style="margin:0 0 24px 0;font-family:${font};font-size:16px;line-height:24px;color:#1a1a1a;">${msg("askchiefAccountIntroOther", requiredActionsText)}</p>
            </#if>
            <table role="presentation" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 24px 0;">
              <tr>
                <td align="center" bgcolor="#1a1a1a" style="border-radius:6px;background-color:#1a1a1a;">
                  <a href="${link}" target="_blank" style="display:inline-block;padding:12px 24px;font-family:${font};font-size:16px;line-height:24px;font-weight:bold;color:#ffffff;text-decoration:none;border-radius:6px;">${button}</a>
                </td>
              </tr>
            </table>
            <p style="${pStyle}"><#if isInvite>${msg("askchiefInviteExpiry", expiry)}<#else>${msg("askchiefActionsExpiry", expiry)}</#if></p>
            <p style="${smallStyle}">${msg("askchiefActionsLinkFallback")}</p>
            <p style="margin:0 0 12px 0;padding:8px 10px;background-color:#f4f2ea;border-radius:4px;font-family:${font};font-size:11px;line-height:15px;color:#6b6a66;word-break:break-all;"><a href="${link}" target="_blank" style="color:#6b6a66;text-decoration:underline;word-break:break-all;">${link}</a></p>
            <p style="${smallStyle}"><#if isInvite>${msg("askchiefInviteUnexpected")}<#else>${msg("askchiefAccountUnexpected")}</#if></p>
            <p style="margin:24px 0 0 0;font-family:${font};font-size:16px;line-height:24px;color:#1a1a1a;">${msg("askchiefActionsSignOff")}</p>
          </td>
        </tr>
        <tr>
          <td align="left" style="padding:20px 8px 0 8px;font-family:${font};font-size:13px;line-height:18px;color:#6b6a66;">
            ${msg("askchiefActionsSupport", msg("askchiefSupportEmail"))}<br>
            ${msg("askchiefActionsFooter")}
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>
</body>
</html>
