From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setbfree: 0.8.7 -> 0.8.8
Date: Fri, 24 Aug 2018 03:30:09 +0000
Message-ID: <45537.c415640478@nixpkgs.nixlore.dev>
In-Reply-To: <45537@nixpkgs.nixlore.dev>
References: <45537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45537#issuecomment-415640478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45537&attempt_id=911a7ddb-c0c9-460f-a878-46b8c2f91d3e)

Attempted: setbfree

Partial log (click to expand)
```
LV2 Version: 2064 0
/nix/store/aq1zsf8wjasysnrpvxyphldzmghvshrr-gcc-wrapper-7.3.0/bin/gcc  -msse -msse2 -mfpmath=sse -ffast-math -fomit-frame-pointer -O3 -fno-finite-math-only -Wall -fPIC -DVERSION="\"0.8.8\"" -DHAVE_LV2_1_8 -DHAVE_MEMSTREAM -fvisibility=hidden -c -o overdrive.o overdrive.c
gcc: error: unrecognized command line option '-msse'; did you mean '-fdse'?
gcc: error: unrecognized command line option '-msse2'
gcc: error: unrecognized command line option '-mfpmath=sse'
make[1]: *** [Makefile:51: overdrive.o] Error 1
make[1]: Leaving directory '/build/setBfree-0.8.8/b_overdrive'
make: *** [Makefile:26: b_overdrive] Error 2
builder for '/nix/store/6b9dxhfpaifxc9kfy8q6ilvsdn6p3fx4-setbfree-0.8.8.drv' failed with exit code 2
error: build of '/nix/store/6b9dxhfpaifxc9kfy8q6ilvsdn6p3fx4-setbfree-0.8.8.drv' failed
```
