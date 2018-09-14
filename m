From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spl/zfs: 0.7.10 -> 0.7.11
Date: Fri, 14 Sep 2018 23:22:33 +0000
Message-ID: <46676.c421508756@nixpkgs.nixlore.dev>
In-Reply-To: <46676@nixpkgs.nixlore.dev>
References: <46676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46676#issuecomment-421508756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46676&attempt_id=7f7d9691-f951-442e-b321-3f8d521e91f5)

Attempted: linuxPackages_latest.zfs

The following builds were skipped because they don't evaluate on aarch64-linux: build

Partial log (click to expand)
```
 /nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/install -c -m 644 zfs.release zfs_config.h module/Module.symvers '/nix/store/8c44k2d5b5djcd4j90g63fibzsy067a7-zfs-kernel-0.7.11-4.18.7/zfs-0.7.11/4.18.7'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8c44k2d5b5djcd4j90g63fibzsy067a7-zfs-kernel-0.7.11-4.18.7
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8c44k2d5b5djcd4j90g63fibzsy067a7-zfs-kernel-0.7.11-4.18.7/lib  /nix/store/8c44k2d5b5djcd4j90g63fibzsy067a7-zfs-kernel-0.7.11-4.18.7/libexec
patching script interpreter paths in /nix/store/8c44k2d5b5djcd4j90g63fibzsy067a7-zfs-kernel-0.7.11-4.18.7
checking for references to /build in /nix/store/8c44k2d5b5djcd4j90g63fibzsy067a7-zfs-kernel-0.7.11-4.18.7...
/nix/store/8c44k2d5b5djcd4j90g63fibzsy067a7-zfs-kernel-0.7.11-4.18.7
```
