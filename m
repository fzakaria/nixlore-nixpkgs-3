From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.7 -> 2.6.8
Date: Fri, 07 Sep 2018 00:44:56 +0000
Message-ID: <46247.c419285280@nixpkgs.nixlore.dev>
In-Reply-To: <46247@nixpkgs.nixlore.dev>
References: <46247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46247#issuecomment-419285280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46247&attempt_id=c109fac9-02d0-4015-b76b-7f1b2959ceef)

Attempted: lynis

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r63g53i2c7gg7z9k8vb3ak1m1ngdq7z5-lynis-2.6.8/bin
patching script interpreter paths in /nix/store/r63g53i2c7gg7z9k8vb3ak1m1ngdq7z5-lynis-2.6.8
/nix/store/r63g53i2c7gg7z9k8vb3ak1m1ngdq7z5-lynis-2.6.8/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/r63g53i2c7gg7z9k8vb3ak1m1ngdq7z5-lynis-2.6.8
```
