From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidndk: Fixes missing libraries for prebuilt clang
Date: Sat, 02 Jun 2018 00:58:08 +0000
Message-ID: <41020.c394044416@nixpkgs.nixlore.dev>
In-Reply-To: <41020@nixpkgs.nixlore.dev>
References: <41020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41020#issuecomment-394044416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41020&attempt_id=d20e869c-fe58-445a-828e-8ede9087a189)

Attempted: androidenv.androidndk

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
