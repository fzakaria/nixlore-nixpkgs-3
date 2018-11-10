From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.11.0 -> 6.12.0
Date: Sat, 10 Nov 2018 14:18:18 +0000
Message-ID: <50136.c437587006@nixpkgs.nixlore.dev>
In-Reply-To: <50136@nixpkgs.nixlore.dev>
References: <50136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50136#issuecomment-437587006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50136&attempt_id=b2f44e8a-3653-4055-a9ff-ecc64631c604)

Attempted: liquidwar, solfege

The following builds were skipped because they don't evaluate on aarch64-linux: faust2csound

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
