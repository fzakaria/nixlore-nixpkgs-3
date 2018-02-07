From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs, spl: 0.7.5 -> 0.7.6
Date: Wed, 07 Feb 2018 22:27:16 +0000
Message-ID: <34713.c363932513@nixpkgs.nixlore.dev>
In-Reply-To: <34713@nixpkgs.nixlore.dev>
References: <34713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34713#issuecomment-363932513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34713&attempt_id=a18a244d-c3a9-4369-98be-dea47ecdc790)

Partial log (click to expand)
```
 /nix/store/jcbv749iz8fbkyaykfd1brfhzr4mb393-coreutils-8.29/bin/install -c -m 644 zfs.release zfs_config.h module/Module.symvers '/nix/store/zj06s905kw7b4kdz4kiqj7hfv74lmhbs-zfs-kernel-0.7.6-4.15.1/zfs-0.7.6/4.15.1'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zj06s905kw7b4kdz4kiqj7hfv74lmhbs-zfs-kernel-0.7.6-4.15.1
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zj06s905kw7b4kdz4kiqj7hfv74lmhbs-zfs-kernel-0.7.6-4.15.1/lib  /nix/store/zj06s905kw7b4kdz4kiqj7hfv74lmhbs-zfs-kernel-0.7.6-4.15.1/libexec
patching script interpreter paths in /nix/store/zj06s905kw7b4kdz4kiqj7hfv74lmhbs-zfs-kernel-0.7.6-4.15.1
checking for references to /build in /nix/store/zj06s905kw7b4kdz4kiqj7hfv74lmhbs-zfs-kernel-0.7.6-4.15.1...
/nix/store/zj06s905kw7b4kdz4kiqj7hfv74lmhbs-zfs-kernel-0.7.6-4.15.1
```
