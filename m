From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spl, zfs: 0.7.8 -> 0.7.9, unstable to latest
Date: Mon, 28 May 2018 19:43:55 +0000
Message-ID: <41093.c392593013@nixpkgs.nixlore.dev>
In-Reply-To: <41093@nixpkgs.nixlore.dev>
References: <41093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41093#issuecomment-392593013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41093&attempt_id=f18430e9-32d6-4447-8e96-951f0bc01eab)

Attempted: linuxPackages.zfs, linuxPackages.zfsUnstable

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bdi9syl0zlbwddpgwsyakjfgbj2zsfkh-zfs-kernel-2018-05-22-4.14.44
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bdi9syl0zlbwddpgwsyakjfgbj2zsfkh-zfs-kernel-2018-05-22-4.14.44/lib  /nix/store/bdi9syl0zlbwddpgwsyakjfgbj2zsfkh-zfs-kernel-2018-05-22-4.14.44/libexec
patching script interpreter paths in /nix/store/bdi9syl0zlbwddpgwsyakjfgbj2zsfkh-zfs-kernel-2018-05-22-4.14.44
checking for references to /build in /nix/store/bdi9syl0zlbwddpgwsyakjfgbj2zsfkh-zfs-kernel-2018-05-22-4.14.44...
/nix/store/bgx8gqkrw8ciw2zygg9wc7m4c4y8pnxk-zfs-kernel-0.7.9-4.14.44
/nix/store/bdi9syl0zlbwddpgwsyakjfgbj2zsfkh-zfs-kernel-2018-05-22-4.14.44
```
