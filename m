From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: add license
Date: Thu, 02 Aug 2018 10:20:49 +0000
Message-ID: <44345.c409879721@nixpkgs.nixlore.dev>
In-Reply-To: <44345@nixpkgs.nixlore.dev>
References: <44345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44345#issuecomment-409879721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44345&attempt_id=609017d6-f9cc-4a88-99e1-5ab2fe2b5205)

Attempted: opencollada

Partial log (click to expand)
```
[ 26%] Built target buffer_static
make[1]: *** [CMakeFiles/Makefile2:362: COLLADABaseUtils/CMakeFiles/OpenCOLLADABaseUtils_static.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 26%] Linking CXX static library ../../lib/libMathMLSolver.a
[ 26%] Built target MathMLSolver_static
[ 26%] Linking CXX static library ../lib/libDAEValidatorLibrary.a
[ 26%] Built target DAEValidatorLibrary
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/54jn0jjaj3l1pys8jf5smm3na8nk4z6j-opencollada-1.6.63.drv' failed with exit code 2
error: build of '/nix/store/54jn0jjaj3l1pys8jf5smm3na8nk4z6j-opencollada-1.6.63.drv' failed
```
