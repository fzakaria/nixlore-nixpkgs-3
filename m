From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: 2018-03-10 -> 2018-08-22
Date: Mon, 15 Oct 2018 17:44:03 +0000
Message-ID: <48472.c429947720@nixpkgs.nixlore.dev>
In-Reply-To: <48472@nixpkgs.nixlore.dev>
References: <48472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48472#issuecomment-429947720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48472&attempt_id=38f5d746-dd71-4438-a110-de5c8f5c54ea)

Attempted: lkl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gkbx5nbb98ihi3bka733iv23sjhcd9qh-lkl-2018-08-22
shrinking /nix/store/gkbx5nbb98ihi3bka733iv23sjhcd9qh-lkl-2018-08-22/bin/lklfuse
shrinking /nix/store/gkbx5nbb98ihi3bka733iv23sjhcd9qh-lkl-2018-08-22/bin/cptofs
shrinking /nix/store/gkbx5nbb98ihi3bka733iv23sjhcd9qh-lkl-2018-08-22/bin/fs2tar
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gkbx5nbb98ihi3bka733iv23sjhcd9qh-lkl-2018-08-22/bin
patching script interpreter paths in /nix/store/gkbx5nbb98ihi3bka733iv23sjhcd9qh-lkl-2018-08-22
/nix/store/gkbx5nbb98ihi3bka733iv23sjhcd9qh-lkl-2018-08-22/bin/lkl-hijack.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/gkbx5nbb98ihi3bka733iv23sjhcd9qh-lkl-2018-08-22...
/nix/store/y6bzsiyqirllq73k8am2gdr42xs8rq0r-lkl-2018-08-22-dev
```
