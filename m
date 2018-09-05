From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gildas: fix build failures
Date: Wed, 05 Sep 2018 13:58:27 +0000
Message-ID: <46095.c418740983@nixpkgs.nixlore.dev>
In-Reply-To: <46095@nixpkgs.nixlore.dev>
References: <46095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46095#issuecomment-418740983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46095&attempt_id=f9b01167-7dd6-4534-891c-d01a831bc929)

Attempted: gildas

Partial log (click to expand)
```
gfortran -c   -fimplicit-none -Wuninitialized -Wunused-variable -Wunused-label   -I./ -I./built/x86_64-darwin-gfortran-openmp -I/private/tmp/nix-build-gildas-20180801_a.drv-0/gildas-src-aug18a/integ/x86_64-darwin-gfortran-openmp/include -Wrealloc-lhs-all -J./built/x86_64-darwin-gfortran-openmp -pipe -fno-backslash -fno-range-check -fno-second-underscore -fPIC -fopenmp -O built/x86_64-darwin-gfortran-openmp/calib-tracked-wsw.f90 -o built/x86_64-darwin-gfortran-openmp/calib-tracked-wsw.o
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: unrecognized command line option '-Wno-unused-command-line-argument'
cpp  -P -traditional -C  -DIEEE="ieee" -DBITS64="bits64" -DDARWIN="darwin" -DFORTRAN2003_PP -ffreestanding -DGFORTRAN="gfortran" -DGFORTRAN_VERSION="730" -DCFITSIO="yes" -DATM2009="atm2009" -DPNG="yes" -DGAG_USE_GTK -DGAG_USE_OPENMP -DGAG_USE_POSIX -DGAG_USE_PYTHON -DGAG_USE_UNDERSCORE    chunk-filler.f90 | grep -v \#pragma > built/x86_64-darwin-gfortran-openmp/chunk-filler.f90
gfortran -c   -fimplicit-none -Wuninitialized -Wunused-variable -Wunused-label   -I./ -I./built/x86_64-darwin-gfortran-openmp -I/private/tmp/nix-build-gildas-20180801_a.drv-0/gildas-src-aug18a/integ/x86_64-darwin-gfortran-openmp/include -Wrealloc-lhs-all -J./built/x86_64-darwin-gfortran-openmp -pipe -fno-backslash -fno-range-check -fno-second-underscore -fPIC -fopenmp -O built/x86_64-darwin-gfortran-openmp/chunk-filler.f90 -o built/x86_64-darwin-gfortran-openmp/chunk-filler.o
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
building of '/nix/store/yq3bsg6dsla6w313cj7wiig684xc52z0-gildas-20180801_a.drv' timed out after 3600 seconds
error: build of '/nix/store/yq3bsg6dsla6w313cj7wiig684xc52z0-gildas-20180801_a.drv' failed
```
