From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: 1.5.0 -> 1.5.0.2
Date: Fri, 07 Sep 2018 05:30:37 +0000
Message-ID: <46280.c419327426@nixpkgs.nixlore.dev>
In-Reply-To: <46280@nixpkgs.nixlore.dev>
References: <46280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46280#issuecomment-419327426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46280&attempt_id=ed97336b-da78-493e-b195-f1e79eae9183)

Attempted: linuxPackages.evdi

Partial log (click to expand)
```
make[5]: *** [/nix/store/bbbfz91yifkqmskdnqz9243b8883shqz-linux-4.14.68-dev/lib/modules/4.14.68/source/scripts/Makefile.build:329: /build/source/module/evdi_drv.o] Error 1
make[4]: *** [/nix/store/bbbfz91yifkqmskdnqz9243b8883shqz-linux-4.14.68-dev/lib/modules/4.14.68/source/Makefile:1527: _module_/build/source/module] Error 2
make[3]: *** [Makefile:146: sub-make] Error 2
make[2]: *** [Makefile:24: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/bbbfz91yifkqmskdnqz9243b8883shqz-linux-4.14.68-dev/lib/modules/4.14.68/build'
make[1]: *** [Makefile:57: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:8: all] Error 2
builder for '/nix/store/n0w8rvpsszs8kdcmnwiggjvdzawqa81r-evdi-1.5.0.2.drv' failed with exit code 2
error: build of '/nix/store/n0w8rvpsszs8kdcmnwiggjvdzawqa81r-evdi-1.5.0.2.drv' failed
```
