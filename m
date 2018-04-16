From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.exfat-nofuse: 2017-06-19 -> 2018-04-16
Date: Mon, 16 Apr 2018 21:29:56 +0000
Message-ID: <39016.c381756170@nixpkgs.nixlore.dev>
In-Reply-To: <39016@nixpkgs.nixlore.dev>
References: <39016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39016#issuecomment-381756170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39016&attempt_id=427f39af-92c6-4ae1-a75e-a9c3e39fb4f4)

Attempted: linuxPackages_latest.exfat-nofuse, linuxPackages.exfat-nofuse

Partial log (click to expand)
```
(.idmap.text+0x0): dangerous relocation: unsupported relocation
arch/arm64/kernel/head.o: In function `__primary_switch':
(.idmap.text+0x348): dangerous relocation: unsupported relocation
(.idmap.text+0x350): dangerous relocation: unsupported relocation
make[2]: *** [/build/linux-4.16.2/Makefile:1041: vmlinux] Error 1
make[1]: *** [Makefile:146: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
builder for '/nix/store/h0l0rn5waqhmhkbgz5lipsl0agjyv57j-linux-4.16.2.drv' failed with exit code 2
cannot build derivation '/nix/store/xp4pixwm0ryx59ixrdv29kmndvci9dsf-exfat-nofuse-2018-04-16-4.16.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qqashs6l0fn2f5y2vfq646d3d3kmh4c6-exfat-nofuse-2018-04-16-4.14.34.drv', '/nix/store/xp4pixwm0ryx59ixrdv29kmndvci9dsf-exfat-nofuse-2018-04-16-4.16.2.drv' failed
```
