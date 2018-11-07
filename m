From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20181001_b -> 20181101_a
Date: Wed, 07 Nov 2018 08:41:35 +0000
Message-ID: <49834.c436547163@nixpkgs.nixlore.dev>
In-Reply-To: <49834@nixpkgs.nixlore.dev>
References: <49834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49834#issuecomment-436547163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49834&attempt_id=1e91a6e8-8683-4511-8d3a-f3138170803f)

Attempted: gildas

Partial log (click to expand)
```
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
gfortran -c   -fimplicit-none -Wuninitialized -Wunused-variable -Wunused-label   -I./ -I./built/x86_64-linux-gfortran-openmp -I/build/gildas-src-nov18a/integ/x86_64-linux-gfortran-openmp/include -Wrealloc-lhs-all -J./built/x86_64-linux-gfortran-openmp -pipe -fno-backslash -fno-range-check -fno-second-underscore -fPIC -fopenmp -O built/x86_64-linux-gfortran-openmp/wincur.f90 -o built/x86_64-linux-gfortran-openmp/wincur.o
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
gfortran -c   -fimplicit-none -Wuninitialized -Wunused-variable -Wunused-label   -I./ -I./built/x86_64-linux-gfortran-openmp -I/build/gildas-src-nov18a/integ/x86_64-linux-gfortran-openmp/include -Wrealloc-lhs-all -J./built/x86_64-linux-gfortran-openmp -pipe -fno-backslash -fno-range-check -fno-second-underscore -fPIC -fopenmp -O built/x86_64-linux-gfortran-openmp/write.f90 -o built/x86_64-linux-gfortran-openmp/write.o
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
building of '/nix/store/5m1vj1qcfl4m7831zf4smwsmb70p2gyd-gildas-20181101_a.drv' timed out after 1800 seconds
error: build of '/nix/store/5m1vj1qcfl4m7831zf4smwsmb70p2gyd-gildas-20181101_a.drv' failed
```
