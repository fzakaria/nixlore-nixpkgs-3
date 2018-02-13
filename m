From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Tue, 13 Feb 2018 15:39:51 +0000
Message-ID: <34477.c365304684@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-365304684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=88524685-be72-4608-94bd-54ae27ce576a)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kq8l0m4rl6rfj9fmnkcqfva6ndbz091s-htop-2.1.0
shrinking /nix/store/kq8l0m4rl6rfj9fmnkcqfva6ndbz091s-htop-2.1.0/bin/htop
gzipping man pages under /nix/store/kq8l0m4rl6rfj9fmnkcqfva6ndbz091s-htop-2.1.0/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kq8l0m4rl6rfj9fmnkcqfva6ndbz091s-htop-2.1.0/bin
patching script interpreter paths in /nix/store/kq8l0m4rl6rfj9fmnkcqfva6ndbz091s-htop-2.1.0
checking for references to /build in /nix/store/kq8l0m4rl6rfj9fmnkcqfva6ndbz091s-htop-2.1.0...
/nix/store/hah7sz6bn1g80p0nfacipfj2da8hr1i2-ncurses-6.1
/nix/store/kq8l0m4rl6rfj9fmnkcqfva6ndbz091s-htop-2.1.0
```
