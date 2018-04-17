From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.wireguard: 0.0.20180304 -> 0.0.20180413
Date: Tue, 17 Apr 2018 02:13:21 +0000
Message-ID: <39035.c381807592@nixpkgs.nixlore.dev>
In-Reply-To: <39035@nixpkgs.nixlore.dev>
References: <39035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39035#issuecomment-381807592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39035&attempt_id=2ea5489e-ac7d-4744-9342-8de32c967161)

Attempted: linuxPackages.wireguard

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
cannot build derivation '/nix/store/hw083ilx4zws0kdc52fhcz3d88599j8q-wireguard-0.0.20180413.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hw083ilx4zws0kdc52fhcz3d88599j8q-wireguard-0.0.20180413.drv' failed
```
