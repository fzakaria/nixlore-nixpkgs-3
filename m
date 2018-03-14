From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dehydrated: 0.5.0 -> 0.6.1
Date: Wed, 14 Mar 2018 23:34:14 +0000
Message-ID: <37041.c373209846@nixpkgs.nixlore.dev>
In-Reply-To: <37041@nixpkgs.nixlore.dev>
References: <37041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37041#issuecomment-373209846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37041&attempt_id=4dac8a61-40fd-40d5-835f-90abec815c21)

Attempted: dehydrated

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iwm04n9vkvgzvhw695a34l1q8x9dczh2-dehydrated-0.6.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iwm04n9vkvgzvhw695a34l1q8x9dczh2-dehydrated-0.6.1/bin
patching script interpreter paths in /nix/store/iwm04n9vkvgzvhw695a34l1q8x9dczh2-dehydrated-0.6.1
/nix/store/iwm04n9vkvgzvhw695a34l1q8x9dczh2-dehydrated-0.6.1/bin/.dehydrated-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/iwm04n9vkvgzvhw695a34l1q8x9dczh2-dehydrated-0.6.1...
/nix/store/iwm04n9vkvgzvhw695a34l1q8x9dczh2-dehydrated-0.6.1
```
