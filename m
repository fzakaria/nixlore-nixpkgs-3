From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable fortify and stackprotector hardening for spl/zfs.
Date: Wed, 27 Jun 2018 14:48:44 +0000
Message-ID: <42654.c400700371@nixpkgs.nixlore.dev>
In-Reply-To: <42654@nixpkgs.nixlore.dev>
References: <42654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42654#issuecomment-400700371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42654&attempt_id=26862abf-feb1-476b-9b40-dbacf40a40b5)

Attempted: linuxPackages.zfs

Partial log (click to expand)
```
 /nix/store/dlrcrmmby0nxr7xwm01yqvbhw8ld068j-coreutils-8.29/bin/install -c -m 644 zfs.release zfs_config.h module/Module.symvers '/nix/store/0sjwmg190b85b9pj3w5q13bs9dyaasgw-zfs-kernel-0.7.9-4.14.52/zfs-0.7.9/4.14.52'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0sjwmg190b85b9pj3w5q13bs9dyaasgw-zfs-kernel-0.7.9-4.14.52
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sjwmg190b85b9pj3w5q13bs9dyaasgw-zfs-kernel-0.7.9-4.14.52/lib  /nix/store/0sjwmg190b85b9pj3w5q13bs9dyaasgw-zfs-kernel-0.7.9-4.14.52/libexec
patching script interpreter paths in /nix/store/0sjwmg190b85b9pj3w5q13bs9dyaasgw-zfs-kernel-0.7.9-4.14.52
checking for references to /build in /nix/store/0sjwmg190b85b9pj3w5q13bs9dyaasgw-zfs-kernel-0.7.9-4.14.52...
/nix/store/0sjwmg190b85b9pj3w5q13bs9dyaasgw-zfs-kernel-0.7.9-4.14.52
```
