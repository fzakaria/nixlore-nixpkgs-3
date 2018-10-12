From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NDISWrapper
Date: Fri, 12 Oct 2018 13:10:38 +0000
Message-ID: <47998.c429320157@nixpkgs.nixlore.dev>
In-Reply-To: <47998@nixpkgs.nixlore.dev>
References: <47998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47998#issuecomment-429320157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47998&attempt_id=a6f2ae97-5566-4f87-b7a3-e2eed5f2ba94)

Attempted: linuxPackages.ndiswrapper

Partial log (click to expand)
```
make[5]: *** [/nix/store/dlk4bsnhp12rkipcp13iiib6fkhls6v6-linux-4.14.75-dev/lib/modules/4.14.75/source/scripts/Makefile.build:329: /build/source/ndiswrapper/driver/crt.o] Error 1
make[4]: *** [/nix/store/dlk4bsnhp12rkipcp13iiib6fkhls6v6-linux-4.14.75-dev/lib/modules/4.14.75/source/Makefile:1527: _module_/build/source/ndiswrapper/driver] Error 2
make[3]: *** [Makefile:146: sub-make] Error 2
make[2]: *** [Makefile:24: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/dlk4bsnhp12rkipcp13iiib6fkhls6v6-linux-4.14.75-dev/lib/modules/4.14.75/build'
make[1]: *** [Makefile:183: modules] Error 2
make[1]: Leaving directory '/build/source/ndiswrapper/driver'
make: *** [Makefile:23: driver] Error 2
builder for '/nix/store/vlfzbfjhswiqi1sfpbxq40bw1kwv8ynw-ndiswrapper-1.62-pre-4.14.75.drv' failed with exit code 2
error: build of '/nix/store/vlfzbfjhswiqi1sfpbxq40bw1kwv8ynw-ndiswrapper-1.62-pre-4.14.75.drv' failed
```
