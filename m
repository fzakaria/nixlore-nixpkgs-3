From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhash: 1.3.3 -> 2018-02-05
Date: Mon, 05 Feb 2018 15:04:00 +0000
Message-ID: <34627.c363110937@nixpkgs.nixlore.dev>
In-Reply-To: <34627@nixpkgs.nixlore.dev>
References: <34627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34627#issuecomment-363110937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34627&attempt_id=a493dce1-8f1e-4c70-9804-9a64b42a4903)

Partial log (click to expand)
```
shrinking /nix/store/h25jh5wmf23mwl894chvx0blfm1an3l8-cmake-3.10.2/bin/cpack
shrinking /nix/store/h25jh5wmf23mwl894chvx0blfm1an3l8-cmake-3.10.2/bin/ctest
shrinking /nix/store/h25jh5wmf23mwl894chvx0blfm1an3l8-cmake-3.10.2/bin/cmake
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h25jh5wmf23mwl894chvx0blfm1an3l8-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/h25jh5wmf23mwl894chvx0blfm1an3l8-cmake-3.10.2
/nix/store/h25jh5wmf23mwl894chvx0blfm1an3l8-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/h25jh5wmf23mwl894chvx0blfm1an3l8-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/h25jh5wmf23mwl894chvx0blfm1an3l8-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/h25jh5wmf23mwl894chvx0blfm1an3l8-cmake-3.10.2...
```
