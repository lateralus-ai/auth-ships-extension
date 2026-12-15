<#ftl output_format="plainText">
<#--
  AskChief executeActions email (plain text). Mirrors html/executeActions.ftl:
  INVITE wording only when the user has the askchief_invite_company attribute
  and the only action is UPDATE_PASSWORD (its MEMBER intro and next steps when
  askchief_invite_role is "member"); NEUTRAL otherwise. Wording lives in
  messages/messages_en.properties. Does not import template.ftl.
-->
<#assign requiredActionsText><#if requiredActions??><#list requiredActions><#items as reqActionItem>${msg("requiredAction.${reqActionItem}")}<#sep>, </#items></#list></#if></#assign>
<#assign inviteCompany = ((user.attributes["askchief_invite_company"])!"")?trim>
<#assign onlyPassword = (requiredActions?? && requiredActions?size == 1 && requiredActions[0] == "UPDATE_PASSWORD")>
<#assign isInvite = (inviteCompany?has_content && onlyPassword)>
<#assign isMember = (isInvite && ((user.attributes["askchief_invite_role"])!"")?trim == "member")>
<#assign invitedBy = ((user.attributes["askchief_invited_by"])!"")?trim>
<#assign firstName = ((user.firstName)!"")?trim>
<#assign expiry = linkExpirationFormatter(linkExpiration)>
<#if firstName?has_content>${msg("askchiefActionsGreeting", firstName)}<#else>${msg("askchiefActionsGreetingNoName")}</#if>

<#if isInvite>
<#if isMember>
<#if invitedBy?has_content>${msg("askchiefMemberIntro", inviteCompany, invitedBy)}<#else>${msg("askchiefMemberIntroNoName", inviteCompany)}</#if>

${msg("askchiefInviteNextTitle")}:
1. ${msg("askchiefMemberNextStep1")}
2. ${msg("askchiefMemberNextStep2")}
<#else>
${msg("askchiefInviteIntro", inviteCompany)}

${msg("askchiefInviteNextTitle")}:
1. ${msg("askchiefInviteNextStep1")}
2. ${msg("askchiefInviteNextStep2")}
</#if>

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
