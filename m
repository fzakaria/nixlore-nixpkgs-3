From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: init at 2018_02_15
Date: Wed, 01 Aug 2018 10:58:21 +0000
Message-ID: <44207.c409536345@nixpkgs.nixlore.dev>
In-Reply-To: <44207@nixpkgs.nixlore.dev>
References: <44207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44207#issuecomment-409536345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44207&attempt_id=23896e0c-e60a-4ead-a022-889319a61b2c)

Attempted: halide

Partial log (click to expand)
```
[ 95%] Linking CXX static library ../../../lib/libhalide_blas.a
[ 95%] Built target halide_blas
Scanning dependencies of target test_halide_blas
[ 95%] Building CXX object apps/linear_algebra/tests/CMakeFiles/test_halide_blas.dir/test_halide_blas.cpp.o
[ 95%] Linking CXX executable ../../../bin/test_halide_blas
[ 95%] Built target test_halide_blas
Scanning dependencies of target eigen_benchmarks
[ 95%] Building CXX object apps/linear_algebra/benchmarks/CMakeFiles/eigen_benchmarks.dir/eigen_benchmarks.cpp.o
building of '/nix/store/cy20g7x8jfpx7ln5q4id9syy0wl9bx04-halide-2018.02.15.drv' timed out after 3600 seconds
error: build of '/nix/store/cy20g7x8jfpx7ln5q4id9syy0wl9bx04-halide-2018.02.15.drv' failed
```
