From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: 1.20.2 -> 1.22
Date: Mon, 26 Feb 2018 06:59:16 +0000
Message-ID: <35640.c368407732@nixpkgs.nixlore.dev>
In-Reply-To: <35640@nixpkgs.nixlore.dev>
References: <35640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35640#issuecomment-368407732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35640&attempt_id=7d958dff-e8b8-49f5-9667-33b8b882c349)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fy2fcdp742xn33pgx8gdb7cj46143yjj-fakeroot-1.22
shrinking /nix/store/fy2fcdp742xn33pgx8gdb7cj46143yjj-fakeroot-1.22/lib/libfakeroot-0.so
shrinking /nix/store/fy2fcdp742xn33pgx8gdb7cj46143yjj-fakeroot-1.22/bin/faked
gzipping man pages under /nix/store/fy2fcdp742xn33pgx8gdb7cj46143yjj-fakeroot-1.22/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fy2fcdp742xn33pgx8gdb7cj46143yjj-fakeroot-1.22/lib  /nix/store/fy2fcdp742xn33pgx8gdb7cj46143yjj-fakeroot-1.22/bin
patching script interpreter paths in /nix/store/fy2fcdp742xn33pgx8gdb7cj46143yjj-fakeroot-1.22
checking for references to /build in /nix/store/fy2fcdp742xn33pgx8gdb7cj46143yjj-fakeroot-1.22...
/nix/store/fy2fcdp742xn33pgx8gdb7cj46143yjj-fakeroot-1.22
```
