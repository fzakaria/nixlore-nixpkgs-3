From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dehydrated: 0.5.0 -> 0.6.1
Date: Wed, 14 Mar 2018 23:34:17 +0000
Message-ID: <37041.c373209856@nixpkgs.nixlore.dev>
In-Reply-To: <37041@nixpkgs.nixlore.dev>
References: <37041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37041#issuecomment-373209856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37041&attempt_id=6c2e13bd-b688-42ba-a568-3a34bd0d2a56)

Attempted: dehydrated

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/10c74sdmavgw17f41s58ln4k4g6z30is-dehydrated-0.6.1/bin
patching script interpreter paths in /nix/store/10c74sdmavgw17f41s58ln4k4g6z30is-dehydrated-0.6.1
/nix/store/10c74sdmavgw17f41s58ln4k4g6z30is-dehydrated-0.6.1/bin/.dehydrated-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/10c74sdmavgw17f41s58ln4k4g6z30is-dehydrated-0.6.1
```
