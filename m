From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.{spl,zfs}: 0.7.11 -> 0.7.12
Date: Fri, 16 Nov 2018 16:28:52 +0000
Message-ID: <50460.c439448387@nixpkgs.nixlore.dev>
In-Reply-To: <50460@nixpkgs.nixlore.dev>
References: <50460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50460#issuecomment-439448387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50460&attempt_id=d43af8bb-4fa2-42c0-86bb-955d43aa7e22)

Attempted: linuxPackages.zfs

Partial log (click to expand)
```
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 zfs.release zfs_config.h module/Module.symvers '/nix/store/7d3lh9rag52wa93vi70ys2dv8vlqxqgv-zfs-kernel-0.7.12-4.14.81/zfs-0.7.12/4.14.81'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7d3lh9rag52wa93vi70ys2dv8vlqxqgv-zfs-kernel-0.7.12-4.14.81
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7d3lh9rag52wa93vi70ys2dv8vlqxqgv-zfs-kernel-0.7.12-4.14.81/lib  /nix/store/7d3lh9rag52wa93vi70ys2dv8vlqxqgv-zfs-kernel-0.7.12-4.14.81/libexec
patching script interpreter paths in /nix/store/7d3lh9rag52wa93vi70ys2dv8vlqxqgv-zfs-kernel-0.7.12-4.14.81
checking for references to /build in /nix/store/7d3lh9rag52wa93vi70ys2dv8vlqxqgv-zfs-kernel-0.7.12-4.14.81...
/nix/store/7d3lh9rag52wa93vi70ys2dv8vlqxqgv-zfs-kernel-0.7.12-4.14.81
```
