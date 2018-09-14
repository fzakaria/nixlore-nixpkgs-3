From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spl/zfs: 0.7.10 -> 0.7.11
Date: Fri, 14 Sep 2018 23:09:35 +0000
Message-ID: <46676.c421506961@nixpkgs.nixlore.dev>
In-Reply-To: <46676@nixpkgs.nixlore.dev>
References: <46676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46676#issuecomment-421506961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46676&attempt_id=b4916337-1f08-43d1-8742-56e59f27735d)

Attempted: linuxPackages_latest.zfs

The following builds were skipped because they don't evaluate on x86_64-linux: build

Partial log (click to expand)
```
 /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/install -c -m 644 zfs.release zfs_config.h module/Module.symvers '/nix/store/cp7v8wxbxk0hgi51cqwyz907v5f5msj2-zfs-kernel-0.7.11-4.18.7/zfs-0.7.11/4.18.7'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cp7v8wxbxk0hgi51cqwyz907v5f5msj2-zfs-kernel-0.7.11-4.18.7
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cp7v8wxbxk0hgi51cqwyz907v5f5msj2-zfs-kernel-0.7.11-4.18.7/lib  /nix/store/cp7v8wxbxk0hgi51cqwyz907v5f5msj2-zfs-kernel-0.7.11-4.18.7/libexec
patching script interpreter paths in /nix/store/cp7v8wxbxk0hgi51cqwyz907v5f5msj2-zfs-kernel-0.7.11-4.18.7
checking for references to /build in /nix/store/cp7v8wxbxk0hgi51cqwyz907v5f5msj2-zfs-kernel-0.7.11-4.18.7...
/nix/store/cp7v8wxbxk0hgi51cqwyz907v5f5msj2-zfs-kernel-0.7.11-4.18.7
```
