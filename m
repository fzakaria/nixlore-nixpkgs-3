From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.11.0 -> 6.12.0
Date: Sat, 10 Nov 2018 13:59:32 +0000
Message-ID: <50136.c437585789@nixpkgs.nixlore.dev>
In-Reply-To: <50136@nixpkgs.nixlore.dev>
References: <50136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50136#issuecomment-437585789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50136&attempt_id=9740c440-0d44-46c9-ab07-eaa4e4acb86a)

Attempted: faust2csound, liquidwar, solfege

Partial log (click to expand)
```
++ local hookName=exitHook
++ case "$(type -t "$hookName")" in
+++ type -t exitHook
++ '[' -z '' ']'
++ return 0
+ set -u
+ eval 'set +o nounset'
++ set +o nounset
+ return 0
+ exit 0
```
