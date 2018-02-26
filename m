From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 4.14.1 -> 4.15.1
Date: Mon, 26 Feb 2018 02:02:30 +0000
Message-ID: <35582.c368369261@nixpkgs.nixlore.dev>
In-Reply-To: <35582@nixpkgs.nixlore.dev>
References: <35582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35582#issuecomment-368369261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35582&attempt_id=791d2d3b-0282-4c74-9cf8-07bf3b4d4487)

Partial log (click to expand)
```
shrinking /nix/store/lg9sw0a5bnz1scnmvv2z3mkfzdyq34c4-btrfs-progs-4.15.1/bin/btrfs-debug-tree
shrinking /nix/store/lg9sw0a5bnz1scnmvv2z3mkfzdyq34c4-btrfs-progs-4.15.1/bin/mkfs.btrfs
shrinking /nix/store/lg9sw0a5bnz1scnmvv2z3mkfzdyq34c4-btrfs-progs-4.15.1/bin/btrfs
gzipping man pages under /nix/store/lg9sw0a5bnz1scnmvv2z3mkfzdyq34c4-btrfs-progs-4.15.1/share/man/
strip is /nix/store/ggjc1mfsicyq31xlg5d51hl9lc21wxnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lg9sw0a5bnz1scnmvv2z3mkfzdyq34c4-btrfs-progs-4.15.1/lib  /nix/store/lg9sw0a5bnz1scnmvv2z3mkfzdyq34c4-btrfs-progs-4.15.1/bin
patching script interpreter paths in /nix/store/lg9sw0a5bnz1scnmvv2z3mkfzdyq34c4-btrfs-progs-4.15.1
/nix/store/lg9sw0a5bnz1scnmvv2z3mkfzdyq34c4-btrfs-progs-4.15.1/bin/fsck.btrfs: interpreter directive changed from "/bin/sh -f" to "/nix/store/i1cyp6w6dfj20c24w2jwwhyl825xr9qh-bash-4.4-p12/bin/sh -f"
checking for references to /build in /nix/store/lg9sw0a5bnz1scnmvv2z3mkfzdyq34c4-btrfs-progs-4.15.1...
/nix/store/lg9sw0a5bnz1scnmvv2z3mkfzdyq34c4-btrfs-progs-4.15.1
```
