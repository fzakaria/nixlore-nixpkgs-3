From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.exfat-nofuse: 2017-06-19 -> 2018-04-16
Date: Tue, 17 Apr 2018 02:31:43 +0000
Message-ID: <39016.c381811707@nixpkgs.nixlore.dev>
In-Reply-To: <39016@nixpkgs.nixlore.dev>
References: <39016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39016#issuecomment-381811707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39016&attempt_id=3ee96491-6e8f-4dbe-b42b-7b5e9747d12b)

Attempted: linuxPackages_latest.exfat-nofuse, linuxPackages.exfat-nofuse

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/acxmswph8q2pb3j7qm3rakqi5k5xjvx5-exfat-nofuse-2018-04-16-4.14.34
shrinking /nix/store/acxmswph8q2pb3j7qm3rakqi5k5xjvx5-exfat-nofuse-2018-04-16-4.14.34/lib/modules/4.14.34/kernel/fs/exfat/exfat.ko
wrong ELF type
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/acxmswph8q2pb3j7qm3rakqi5k5xjvx5-exfat-nofuse-2018-04-16-4.14.34/lib
patching script interpreter paths in /nix/store/acxmswph8q2pb3j7qm3rakqi5k5xjvx5-exfat-nofuse-2018-04-16-4.14.34
checking for references to /build in /nix/store/acxmswph8q2pb3j7qm3rakqi5k5xjvx5-exfat-nofuse-2018-04-16-4.14.34...
wrong ELF type
/nix/store/72gdg282f4wwfgcsrmmfdx5jqxd9mg96-exfat-nofuse-2018-04-16-4.16.2
/nix/store/acxmswph8q2pb3j7qm3rakqi5k5xjvx5-exfat-nofuse-2018-04-16-4.14.34
```
