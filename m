From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dehydrated: 0.4.0 -> 0.5.0
Date: Mon, 26 Feb 2018 05:40:12 +0000
Message-ID: <35621.c368395735@nixpkgs.nixlore.dev>
In-Reply-To: <35621@nixpkgs.nixlore.dev>
References: <35621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35621#issuecomment-368395735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35621&attempt_id=4bf31c16-dd85-45fe-a5d7-c2b3df2f7709)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k32rkdrgmyvwnrcqk437201c5igx9sll-dehydrated-0.5.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k32rkdrgmyvwnrcqk437201c5igx9sll-dehydrated-0.5.0/bin
patching script interpreter paths in /nix/store/k32rkdrgmyvwnrcqk437201c5igx9sll-dehydrated-0.5.0
/nix/store/k32rkdrgmyvwnrcqk437201c5igx9sll-dehydrated-0.5.0/bin/.dehydrated-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/k32rkdrgmyvwnrcqk437201c5igx9sll-dehydrated-0.5.0...
/nix/store/k32rkdrgmyvwnrcqk437201c5igx9sll-dehydrated-0.5.0
```
