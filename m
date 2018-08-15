From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: 0.4.5 -> 0.6.0
Date: Wed, 15 Aug 2018 22:49:55 +0000
Message-ID: <45041.c413363651@nixpkgs.nixlore.dev>
In-Reply-To: <45041@nixpkgs.nixlore.dev>
References: <45041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45041#issuecomment-413363651
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau maybe this message slipped under the cracks earlier today
```
[09:45:43] <samueldr> timokau[m]: urbit is already 0.6.0 on master it looks like; this feels more like an issue with how the user attempted the backport
[09:46:23] <samueldr> as for whether this was fine to backport, rules are still fuzzy :/
```
[Current master has 0.6.0 already](https://github.com/NixOS/nixpkgs/blob/d2b08c432cc9ec35691ab27085dfc7c6f404448b/pkgs/misc/urbit/default.nix#L7)

@bsima was it your intention to backport 0.6.0 to 18.03?
