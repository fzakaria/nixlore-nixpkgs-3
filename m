From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable fortify and stackprotector hardening for spl/zfs.
Date: Wed, 27 Jun 2018 14:35:01 +0000
Message-ID: <42654.c400695186@nixpkgs.nixlore.dev>
In-Reply-To: <42654@nixpkgs.nixlore.dev>
References: <42654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42654#issuecomment-400695186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42654&attempt_id=d2250121-c769-4d52-903b-8073f5e8e90c)

Attempted: linuxPackages.zfs

Partial log (click to expand)
```
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install -c -m 644 zfs.release zfs_config.h module/Module.symvers '/nix/store/b7zkw6nm6vdmj43b0hdh54p4v2xjszn0-zfs-kernel-0.7.9-4.14.52/zfs-0.7.9/4.14.52'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b7zkw6nm6vdmj43b0hdh54p4v2xjszn0-zfs-kernel-0.7.9-4.14.52
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7zkw6nm6vdmj43b0hdh54p4v2xjszn0-zfs-kernel-0.7.9-4.14.52/lib  /nix/store/b7zkw6nm6vdmj43b0hdh54p4v2xjszn0-zfs-kernel-0.7.9-4.14.52/libexec
patching script interpreter paths in /nix/store/b7zkw6nm6vdmj43b0hdh54p4v2xjszn0-zfs-kernel-0.7.9-4.14.52
checking for references to /build in /nix/store/b7zkw6nm6vdmj43b0hdh54p4v2xjszn0-zfs-kernel-0.7.9-4.14.52...
/nix/store/b7zkw6nm6vdmj43b0hdh54p4v2xjszn0-zfs-kernel-0.7.9-4.14.52
```
