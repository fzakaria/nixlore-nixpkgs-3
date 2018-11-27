From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfsutils: fix cross compilation
Date: Tue, 27 Nov 2018 21:27:02 +0000
Message-ID: <51145.c442223289@nixpkgs.nixlore.dev>
In-Reply-To: <51145@nixpkgs.nixlore.dev>
References: <51145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51145#issuecomment-442223289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51145&attempt_id=d19af6c5-2415-4514-b0fa-fdb2f0286d6a)

Attempted: jfsutils

Partial log (click to expand)
```
shrinking /nix/store/szrhyyxdb0dak0dddmnjispj7gyn3d24-jfsutils-1.1.15/sbin/jfs_logdump
shrinking /nix/store/szrhyyxdb0dak0dddmnjispj7gyn3d24-jfsutils-1.1.15/sbin/jfs_fsck
shrinking /nix/store/szrhyyxdb0dak0dddmnjispj7gyn3d24-jfsutils-1.1.15/sbin/jfs_debugfs
shrinking /nix/store/szrhyyxdb0dak0dddmnjispj7gyn3d24-jfsutils-1.1.15/sbin/fsck.jfs
gzipping man pages under /nix/store/szrhyyxdb0dak0dddmnjispj7gyn3d24-jfsutils-1.1.15/share/man/
strip is /nix/store/s2w9vjvw4m3g4cg0g7kc89nxrb8i6amm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/szrhyyxdb0dak0dddmnjispj7gyn3d24-jfsutils-1.1.15/sbin
patching script interpreter paths in /nix/store/szrhyyxdb0dak0dddmnjispj7gyn3d24-jfsutils-1.1.15
checking for references to /build/ in /nix/store/szrhyyxdb0dak0dddmnjispj7gyn3d24-jfsutils-1.1.15...
moving /nix/store/szrhyyxdb0dak0dddmnjispj7gyn3d24-jfsutils-1.1.15/sbin/* to /nix/store/szrhyyxdb0dak0dddmnjispj7gyn3d24-jfsutils-1.1.15/bin
```
