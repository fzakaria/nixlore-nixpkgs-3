From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.8 -> 2.6.9
Date: Thu, 20 Sep 2018 17:19:50 +0000
Message-ID: <47015.c423264516@nixpkgs.nixlore.dev>
In-Reply-To: <47015@nixpkgs.nixlore.dev>
References: <47015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47015#issuecomment-423264516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47015&attempt_id=0c706779-1afb-4931-af83-fad3a56756b7)

Attempted: lynis

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/946f185y53h7njifvyjk6ivpmzv0ilzw-lynis-2.6.9/bin
patching script interpreter paths in /nix/store/946f185y53h7njifvyjk6ivpmzv0ilzw-lynis-2.6.9
/nix/store/946f185y53h7njifvyjk6ivpmzv0ilzw-lynis-2.6.9/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/946f185y53h7njifvyjk6ivpmzv0ilzw-lynis-2.6.9
```
