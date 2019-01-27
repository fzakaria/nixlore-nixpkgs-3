From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Sun, 27 Jan 2019 19:01:09 +0000
Message-ID: <17494.c457944435@nixpkgs.nixlore.dev>
In-Reply-To: <17494@nixpkgs.nixlore.dev>
References: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-457944435
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
18:45 <infinisil> samueldr: I'm removing #17494 from the milestone, that alright? Nobody seems to really care much about it
18:45 <{^_^}> https://github.com/NixOS/nixpkgs/pull/17494 (by cmfwyp, 2 years ago, open): nixos: set default for boot.tmpOnTmpfs to true
18:48 <samueldr> I think a definitive action (merge / close) might need to happen with regards to the question, rather than moving it on the side
18:50 <samueldr> and with the discussion happpening in the PR, and previous discussions on different nixos irc channels, I think that it should be closed; disk space being a cheaper resource to abuse than working memory (RAM) means it probably is better to keep the current default
18:50 <samueldr> *especially* considering how not all FSes can receive a swap file
18:56 <gchristensen> +1
18:56 <gchristensen> but also kinda wish deleting temp on boot was default
18:56 <samueldr> that's probably the more right alternative to the same intents
18:57 <samueldr> though I was thinking it might need a "once you're installed" section to an installation appendix, with common configuration stories
18:57 <gchristensen> a GREAT idea
18:58 <infinisil> Alright I'll close it 
```
