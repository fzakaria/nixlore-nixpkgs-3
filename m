From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.{spl,zfs}: 0.7.11 -> 0.7.12
Date: Fri, 16 Nov 2018 17:20:03 +0000
Message-ID: <50460.c439464279@nixpkgs.nixlore.dev>
In-Reply-To: <50460@nixpkgs.nixlore.dev>
References: <50460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50460#issuecomment-439464279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50460&attempt_id=7e2bf681-37ec-4276-af8b-c4c1bc4086be)

Attempted: linuxPackages_latest.zfs

Partial log (click to expand)
```
 /nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/install -c -m 644 zfs.release zfs_config.h module/Module.symvers '/nix/store/k0yx98nzkrpxp19h8qlpn63vrdlyh8vv-zfs-kernel-0.7.12-4.19.2/zfs-0.7.12/4.19.2'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k0yx98nzkrpxp19h8qlpn63vrdlyh8vv-zfs-kernel-0.7.12-4.19.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k0yx98nzkrpxp19h8qlpn63vrdlyh8vv-zfs-kernel-0.7.12-4.19.2/lib  /nix/store/k0yx98nzkrpxp19h8qlpn63vrdlyh8vv-zfs-kernel-0.7.12-4.19.2/libexec
patching script interpreter paths in /nix/store/k0yx98nzkrpxp19h8qlpn63vrdlyh8vv-zfs-kernel-0.7.12-4.19.2
checking for references to /build in /nix/store/k0yx98nzkrpxp19h8qlpn63vrdlyh8vv-zfs-kernel-0.7.12-4.19.2...
/nix/store/k0yx98nzkrpxp19h8qlpn63vrdlyh8vv-zfs-kernel-0.7.12-4.19.2
```
