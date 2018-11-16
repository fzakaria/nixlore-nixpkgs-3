From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.{spl,zfs}: 0.7.11 -> 0.7.12
Date: Fri, 16 Nov 2018 17:05:30 +0000
Message-ID: <50460.c439459964@nixpkgs.nixlore.dev>
In-Reply-To: <50460@nixpkgs.nixlore.dev>
References: <50460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50460#issuecomment-439459964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50460&attempt_id=65285df8-aaf8-477e-9959-bb0832cd93b0)

Attempted: linuxPackages_latest.zfs

Partial log (click to expand)
```
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 zfs.release zfs_config.h module/Module.symvers '/nix/store/2s267vn1rs7sdqmgxq28gprgfpmh48qj-zfs-kernel-0.7.12-4.19.2/zfs-0.7.12/4.19.2'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2s267vn1rs7sdqmgxq28gprgfpmh48qj-zfs-kernel-0.7.12-4.19.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2s267vn1rs7sdqmgxq28gprgfpmh48qj-zfs-kernel-0.7.12-4.19.2/lib  /nix/store/2s267vn1rs7sdqmgxq28gprgfpmh48qj-zfs-kernel-0.7.12-4.19.2/libexec
patching script interpreter paths in /nix/store/2s267vn1rs7sdqmgxq28gprgfpmh48qj-zfs-kernel-0.7.12-4.19.2
checking for references to /build in /nix/store/2s267vn1rs7sdqmgxq28gprgfpmh48qj-zfs-kernel-0.7.12-4.19.2...
/nix/store/2s267vn1rs7sdqmgxq28gprgfpmh48qj-zfs-kernel-0.7.12-4.19.2
```
