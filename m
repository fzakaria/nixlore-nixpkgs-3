From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce hardware/bladeRF module
Date: Thu, 22 Nov 2018 11:34:53 +0000
Message-ID: <47297.c441002830@nixpkgs.nixlore.dev>
In-Reply-To: <47297@nixpkgs.nixlore.dev>
References: <47297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47297#issuecomment-441002830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47297&attempt_id=5964cbdf-5b9a-4d4f-b4f6-18ff02793720)

Attempted: libbladeRF

Partial log (click to expand)
```
[ 16%] Building C object host/libraries/libbladeRF/CMakeFiles/libbladerf_shared.dir/src/driver/thirdparty/adi/ad9361.c.o
/tmp/nix-build-libbladeRF-2.0.2.drv-0/source/host/libraries/libbladeRF/src/driver/thirdparty/adi/ad9361.c:44:10: fatal error: 'malloc.h' file not found
#include <malloc.h>
         ^~~~~~~~~~
1 error generated.
make[2]: *** [host/libraries/libbladeRF/CMakeFiles/libbladerf_shared.dir/build.make:583: host/libraries/libbladeRF/CMakeFiles/libbladerf_shared.dir/src/driver/thirdparty/adi/ad9361.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:216: host/libraries/libbladeRF/CMakeFiles/libbladerf_shared.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/h00wyqg17420f4lk5cyh0m4d1s5jxyy0-libbladeRF-2.0.2.drv' failed with exit code 2
error: build of '/nix/store/h00wyqg17420f4lk5cyh0m4d1s5jxyy0-libbladeRF-2.0.2.drv' failed
```
