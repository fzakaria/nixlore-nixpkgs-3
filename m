From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.25.0 -> 0.25.1; mint 0.1.0 -> 0.2.0
Date: Tue, 31 Jul 2018 10:04:01 +0000
Message-ID: <44237.c409167081@nixpkgs.nixlore.dev>
In-Reply-To: <44237@nixpkgs.nixlore.dev>
References: <44237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44237#issuecomment-409167081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44237&attempt_id=cd9ad215-a260-42c2-9f2f-61c9f75ccde3)

Attempted: shards, crystal

The following builds were skipped because they don't evaluate on x86_64-darwin: mint

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash CRFLAGS=--release
crystal build src/shards.cr -o bin/shards --release
installing
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/04291f0qvcqism4dnkjs899magg427k1-shards-0.8.1/bin
patching script interpreter paths in /nix/store/04291f0qvcqism4dnkjs899magg427k1-shards-0.8.1
/nix/store/04291f0qvcqism4dnkjs899magg427k1-shards-0.8.1
/nix/store/gn85hki6lcppmaw8dbf61lvy6h04gmb3-crystal-0.25.1
```
