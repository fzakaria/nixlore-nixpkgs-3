From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.exfat-nofuse: 2017-06-19 -> 2018-04-16
Date: Mon, 16 Apr 2018 21:38:34 +0000
Message-ID: <39016.c381758469@nixpkgs.nixlore.dev>
In-Reply-To: <39016@nixpkgs.nixlore.dev>
References: <39016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39016#issuecomment-381758469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39016&attempt_id=71af86b5-17ff-42cb-b80e-37229fcf2120)

Attempted: linuxPackages.exfat-nofuse

Partial log (click to expand)
```
(.idmap.text+0x0): dangerous relocation: unsupported relocation
arch/arm64/kernel/head.o: In function `__primary_switch':
(.idmap.text+0x308): dangerous relocation: unsupported relocation
(.idmap.text+0x310): dangerous relocation: unsupported relocation
make[2]: *** [/build/linux-4.14.34/Makefile:1021: vmlinux] Error 1
make[1]: *** [Makefile:146: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
builder for '/nix/store/3q14iwpbv89min8klq0zqnry2k40dlzi-linux-4.14.34.drv' failed with exit code 2
cannot build derivation '/nix/store/qqashs6l0fn2f5y2vfq646d3d3kmh4c6-exfat-nofuse-2018-04-16-4.14.34.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qqashs6l0fn2f5y2vfq646d3d3kmh4c6-exfat-nofuse-2018-04-16-4.14.34.drv' failed
```
