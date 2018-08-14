From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfsUnstable: 2018-05-22 -> 2018-08-13
Date: Tue, 14 Aug 2018 06:00:28 +0000
Message-ID: <45012.c412763318@nixpkgs.nixlore.dev>
In-Reply-To: <45012@nixpkgs.nixlore.dev>
References: <45012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45012#issuecomment-412763318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45012&attempt_id=d2204e02-77b8-4b49-bb0e-8136db967796)

Attempted: linuxPackages.zfsUnstable

Partial log (click to expand)
```
make[3]: Leaving directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k6g3n2qjp3n5hnalpj2idw0r87jy94k2-zfs-kernel-2018-08-13-4.14.62
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6g3n2qjp3n5hnalpj2idw0r87jy94k2-zfs-kernel-2018-08-13-4.14.62/lib
patching script interpreter paths in /nix/store/k6g3n2qjp3n5hnalpj2idw0r87jy94k2-zfs-kernel-2018-08-13-4.14.62
checking for references to /build in /nix/store/k6g3n2qjp3n5hnalpj2idw0r87jy94k2-zfs-kernel-2018-08-13-4.14.62...
/nix/store/k6g3n2qjp3n5hnalpj2idw0r87jy94k2-zfs-kernel-2018-08-13-4.14.62
```
