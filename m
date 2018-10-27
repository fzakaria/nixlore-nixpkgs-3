From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.9 -> 2.0
Date: Sat, 27 Oct 2018 06:05:03 +0000
Message-ID: <49216.c433594342@nixpkgs.nixlore.dev>
In-Reply-To: <49216@nixpkgs.nixlore.dev>
References: <49216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49216#issuecomment-433594342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49216&attempt_id=7dec0416-2883-48c1-ba84-c95881e96262)

Attempted: nnn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/05md0g7ygi7wbcglxnv2gv8w5pfy4vy5-nnn-2.0
shrinking /nix/store/05md0g7ygi7wbcglxnv2gv8w5pfy4vy5-nnn-2.0/bin/nnn
gzipping man pages under /nix/store/05md0g7ygi7wbcglxnv2gv8w5pfy4vy5-nnn-2.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/05md0g7ygi7wbcglxnv2gv8w5pfy4vy5-nnn-2.0/bin
patching script interpreter paths in /nix/store/05md0g7ygi7wbcglxnv2gv8w5pfy4vy5-nnn-2.0
/nix/store/05md0g7ygi7wbcglxnv2gv8w5pfy4vy5-nnn-2.0/bin/nlay: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/05md0g7ygi7wbcglxnv2gv8w5pfy4vy5-nnn-2.0...
/nix/store/05md0g7ygi7wbcglxnv2gv8w5pfy4vy5-nnn-2.0
```
