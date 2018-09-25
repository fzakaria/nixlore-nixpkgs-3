From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gildas: 20180801_a -> 20180901_a
Date: Tue, 25 Sep 2018 14:10:36 +0000
Message-ID: <46159.c424358843@nixpkgs.nixlore.dev>
In-Reply-To: <46159@nixpkgs.nixlore.dev>
References: <46159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46159#issuecomment-424358843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46159&attempt_id=2e60321b-0561-494b-9200-de1e8021b6f9)

Attempted: gildas

Partial log (click to expand)
```

         par(2) = vinf

Warning: 'vinf' may be used uninitialized in this function [-Wmaybe-uninitialized]
cpp  -P -traditional -C  -DIEEE="ieee" -DBITS64="bits64" -DLINUX="linux" -DFORTRAN2003_PP -ffreestanding -DGFORTRAN="gfortran" -DGFORTRAN_VERSION="730" -DCFITSIO="yes" -DATM2009="atm2009" -DPNG="yes" -DGAG_USE_GTK -DGAG_USE_OPENMP -DGAG_USE_POSIX -DGAG_USE_PYTHON -DGAG_USE_UNDERSCORE    get.f90 | grep -v \#pragma > built/x86_64-linux-gfortran-openmp/get.f90
gfortran -c   -fimplicit-none -Wuninitialized -Wunused-variable -Wunused-label   -I./ -I./built/x86_64-linux-gfortran-openmp -I/build/gildas-src-sep18a/integ/x86_64-linux-gfortran-openmp/include -Wrealloc-lhs-all -J./built/x86_64-linux-gfortran-openmp -pipe -fno-backslash -fno-range-check -fno-second-underscore -fPIC -fopenmp -O built/x86_64-linux-gfortran-openmp/get.f90 -o built/x86_64-linux-gfortran-openmp/get.o
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
building of '/nix/store/fsj979a020swyf6m6d7bqygi7mk4v79n-gildas-20180901_a.drv' timed out after 3600 seconds
error: build of '/nix/store/fsj979a020swyf6m6d7bqygi7mk4v79n-gildas-20180901_a.drv' failed
```
