From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepasty: make it a package again
Date: Sun, 01 Apr 2018 17:26:23 +0000
Message-ID: <38300.c377802420@nixpkgs.nixlore.dev>
In-Reply-To: <38300@nixpkgs.nixlore.dev>
References: <38300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38300#issuecomment-377802420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38300&attempt_id=2555581a-0422-4259-bfbf-d7eeec882cc4)

Attempted: bepasty

Partial log (click to expand)
```
make[3]: Entering directory '/private/tmp/nix-build-rustc-1.24.0.drv-0/rustc-1.24.0-src/build/x86_64-apple-darwin/llvm/build'
[ 32%] Building CXX object lib/Transforms/Coroutines/CMakeFiles/LLVMCoroutines.dir/Coroutines.cpp.o
[ 32%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/LoopLoadElimination.cpp.o
[ 32%] Building CXX object lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/InferFunctionAttrs.cpp.o
building of '/nix/store/xf4jw7a54gn7dxry8qqgb8vp0llqc8pv-rustc-1.24.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/3ga07ndrczi8v8chj01hp74n8jfavs83-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9413l1rvnrnvwa2nzpm0zhbd94pcyk8f-geckodriver-unstable-2018-02-24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nmw4wj9rz1wna5v080h6aq9lcq65yby2-python2.7-selenium-3.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2djriqzrwr3j9r9bqs0h3kz3n7a1v5xs-python2.7-bepasty-0.4.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2djriqzrwr3j9r9bqs0h3kz3n7a1v5xs-python2.7-bepasty-0.4.0.drv' failed
```
