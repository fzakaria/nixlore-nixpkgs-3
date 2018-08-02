From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: include pcre.h (KhronosGroup/OpenCOLLADA#570)
Date: Thu, 02 Aug 2018 01:22:06 +0000
Message-ID: <44126.c409774833@nixpkgs.nixlore.dev>
In-Reply-To: <44126@nixpkgs.nixlore.dev>
References: <44126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44126#issuecomment-409774833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44126&attempt_id=23c12006-003b-447d-b900-4d04ebac47b5)

Attempted: opencollada

Partial log (click to expand)
```
                                ^
/tmp/nix-build-opencollada-1.6.63.drv-0/source/COLLADABaseUtils/include/COLLADABUPcreCompiledPattern.h:17:26: note: previous definition is here
typedef struct real_pcre pcre;
                         ^
1 error generated.
make[2]: *** [COLLADABaseUtils/CMakeFiles/OpenCOLLADABaseUtils_static.dir/build.make:76: COLLADABaseUtils/CMakeFiles/OpenCOLLADABaseUtils_static.dir/src/COLLADABUURI.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:362: COLLADABaseUtils/CMakeFiles/OpenCOLLADABaseUtils_static.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/kji4l8dqj0cab5x1nhprqx97dp409v8p-opencollada-1.6.63.drv' failed with exit code 2
error: build of '/nix/store/kji4l8dqj0cab5x1nhprqx97dp409v8p-opencollada-1.6.63.drv' failed
```
