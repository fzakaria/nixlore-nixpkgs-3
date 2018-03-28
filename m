From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: 3.8.3 -> 3.8.4
Date: Wed, 28 Mar 2018 08:38:19 +0000
Message-ID: <37973.c376807411@nixpkgs.nixlore.dev>
In-Reply-To: <37973@nixpkgs.nixlore.dev>
References: <37973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37973#issuecomment-376807411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37973&attempt_id=fabdcd15-f2ad-4297-a5af-c28c46e2d08b)

Attempted: petsc

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
/nix/store/lw70py7fzy19sq7fz3ljzs18amxixmh2-gfortran-wrapper-7.3.0/bin/gcc -DL2SIZE=33554432 -I/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/include -I/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/..//include -I/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/..//include/contrib -DAdd_ -DF77_INTEGER=int -DStringSunStyle -DATL_OS_OSX -DATL_ARCH_IBMz13 -DATL_SSE3 -DATL_SSE2 -DATL_USE64BITS -m64  -O -fomit-frame-pointer -msse3 -m64 -o xemit_lamch emit_lamch.o -lm
/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/bin/ATLrun.sh /private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/tune/sysinfo xemit_lamch
cp res/atlas_?lamch.h /private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/include/.
make[3]: Leaving directory '/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/tune/sysinfo'
make[2]: Leaving directory '/private/tmp/nix-build-atlas-3.10.3.drv-0/ATLAS/build/bin'
building of '/nix/store/16a8fc1l9567f3rdjmdwcq90h3kziapp-atlas-3.10.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/gap36lifxjmjq7gfswm6lf3abav3bgjb-liblapack-3.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jfykysbd1n0nb8jwhdphmda0740lb7vl-petsc-3.8.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jfykysbd1n0nb8jwhdphmda0740lb7vl-petsc-3.8.4.drv' failed
```
