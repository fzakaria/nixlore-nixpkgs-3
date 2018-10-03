From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvie/vim-flake8: init at 2018-09-21
Date: Wed, 03 Oct 2018 21:32:02 +0000
Message-ID: <47774.c426811001@nixpkgs.nixlore.dev>
In-Reply-To: <47774@nixpkgs.nixlore.dev>
References: <47774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47774#issuecomment-426811001
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH, I don't know whether the Python version that's used to run Flake8
affects its assumptions regarding the Python files being validated.

If any of the flake8 packages works equally well, I suppose we could add an
explicit dependency to an arbitrary one. However, I imagine that might
trigger further problems if another version of flake8 is already installed.

In short, I'm not quite knowledgeable enough on what is common Nix practice
in such cases to really weigh in on the matter.

On Wed, Oct 3, 2018 at 10:31 PM Jörg Thalheim <notifications@github.com>
wrote:

> Does it actually make a difference for flake8 if it is python2 or python3?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/47774#issuecomment-426790674>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AANqWTk24W9W8hUevRBeVyG4adQXO1A_ks5uhR6xgaJpZM4XGSrz>
> .[image: Web Bug from
> https://github.com/notifications/beacon/AANqWWLbLEMlg_bpxU3Q2sx1CX3JnHNGks5uhR6xgaJpZM4XGSrz.gif]
> {"api_version":"1.0","publisher":{"api_key":"05dde50f1d1a384dd78767c55493e4bb","name":"GitHub"},"entity":{"external_key":"github/NixOS/nixpkgs","title":"NixOS/nixpkgs","subtitle":"GitHub
> repository","main_image_url":"
> https://assets-cdn.github.com/images/email/message_cards/header.png
> ","avatar_image_url":"
> https://assets-cdn.github.com/images/email/message_cards/avatar.png","action":{"name":"Open
> in GitHub","url":"https://github.com/NixOS/nixpkgs"}},"updates":{"snippets":[{"icon":"PERSON","message":"@Mic92
> in #47774: Does it actually make a difference for flake8 if it is python2
> or python3?"}],"action":{"name":"View Pull Request","url":"
> https://github.com/NixOS/nixpkgs/pull/47774#issuecomment-426790674"}}} [
> { "@context": "http://schema.org", "@type": "EmailMessage",
> "potentialAction": { "@type": "ViewAction", "target": "
> https://github.com/NixOS/nixpkgs/pull/47774#issuecomment-426790674",
> "url": "https://github.com/NixOS/nixpkgs/pull/47774#issuecomment-426790674",
> "name": "View Pull Request" }, "description": "View this Pull Request on
> GitHub", "publisher": { "@type": "Organization", "name": "GitHub", "url": "
> https://github.com" } }, { "@type": "MessageCard", "@context": "
> http://schema.org/extensions", "hideOriginalBody": "false", "originator":
> "AF6C5A86-E920-430C-9C59-A73278B5EFEB", "title": "Re: [NixOS/nixpkgs]
> nvie/vim-flake8: init at 2018-09-21 (#47774)", "sections": [ { "text": "",
> "activityTitle": "**Jörg Thalheim**", "activityImage": "
> https://assets-cdn.github.com/images/email/message_cards/avatar.png",
> "activitySubtitle": "@Mic92", "facts": [ ] } ], "potentialAction": [ {
> "name": "Add a comment", "@type": "ActionCard", "inputs": [ {
> "isMultiLine": true, "@type": "TextInput", "id": "IssueComment",
> "isRequired": false } ], "actions": [ { "name": "Comment", "@type":
> "HttpPOST", "target": "https://api.github.com", "body":
> "{\n\"commandName\": \"IssueComment\",\n\"repositoryFullName\":
> \"NixOS/nixpkgs\",\n\"issueId\": 47774,\n\"IssueComment\":
> \"{{IssueComment.value}}\"\n}" } ] }, { "targets": [ { "os": "default",
> "uri": "https://github.com/NixOS/nixpkgs/pull/47774#issuecomment-426790674"
> } ], "@type": "OpenUri", "name": "View on GitHub" }, { "name":
> "Unsubscribe", "@type": "HttpPOST", "target": "https://api.github.com",
> "body": "{\n\"commandName\": \"MuteNotification\",\n\"threadId\":
> 387525363\n}" } ], "themeColor": "26292E" } ]

--
Klaas van Schelven
+31 6 811 599 10
