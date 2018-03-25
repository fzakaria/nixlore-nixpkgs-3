From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 1.5.0 -> 1.5.0.2
Date: Sun, 25 Mar 2018 20:42:11 +0000
Message-ID: <37791.c376001769@nixpkgs.nixlore.dev>
In-Reply-To: <37791@nixpkgs.nixlore.dev>
References: <37791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37791#issuecomment-376001769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37791&attempt_id=412ca431-7bb7-4c53-a4da-09dcef94a177)

Attempted: linuxPackages.evdi

Partial log (click to expand)
```
make[5]: *** [/nix/store/ppa9alxarcg75ps2xwpky5x88jc93ncy-linux-4.14.30-dev/lib/modules/4.14.30/source/scripts/Makefile.build:329: /build/source/module/evdi_drv.o] Error 1
make[4]: *** [/nix/store/ppa9alxarcg75ps2xwpky5x88jc93ncy-linux-4.14.30-dev/lib/modules/4.14.30/source/Makefile:1519: _module_/build/source/module] Error 2
make[3]: *** [Makefile:146: sub-make] Error 2
make[2]: *** [Makefile:24: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/ppa9alxarcg75ps2xwpky5x88jc93ncy-linux-4.14.30-dev/lib/modules/4.14.30/build'
make[1]: *** [Makefile:57: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:8: all] Error 2
builder for '/nix/store/9v6pgaclsagqmv0lxz75za74bs8q198i-evdi-1.5.0.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/9v6pgaclsagqmv0lxz75za74bs8q198i-evdi-1.5.0.2.drv' failed
```
