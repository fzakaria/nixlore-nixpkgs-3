From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Fri, 22 Jun 2018 00:53:28 +0000
Message-ID: <42324.c399287454@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399287454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=164f7304-ccc5-4a10-98d1-c6ca85950737)

Attempted: libblockdev, libselinux, libsepol, lvm2, ntfs3g, parted, pcsclite, udisksMinimal, volume_key

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xlq2x48wglm5bh4c8gjbh24jaqqbx5dg-libblockdev-2.18-dev
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xlq2x48wglm5bh4c8gjbh24jaqqbx5dg-libblockdev-2.18-dev/lib
patching script interpreter paths in /nix/store/xlq2x48wglm5bh4c8gjbh24jaqqbx5dg-libblockdev-2.18-dev
checking for references to /build in /nix/store/xlq2x48wglm5bh4c8gjbh24jaqqbx5dg-libblockdev-2.18-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/sw39yzrm6qa8c8yrk2ij7hdxhhavl2nb-libblockdev-2.18-devdoc
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sw39yzrm6qa8c8yrk2ij7hdxhhavl2nb-libblockdev-2.18-devdoc
checking for references to /build in /nix/store/sw39yzrm6qa8c8yrk2ij7hdxhhavl2nb-libblockdev-2.18-devdoc...
error: build of '/nix/store/9hk2n7bc9bfwyxjp72wilijvi68napqq-udisks-2.7.6.drv' failed
```
