From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: fix darwin build
Date: Sat, 27 Oct 2018 18:49:47 +0000
Message-ID: <49295.c433645777@nixpkgs.nixlore.dev>
In-Reply-To: <49295@nixpkgs.nixlore.dev>
References: <49295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49295#issuecomment-433645777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49295&attempt_id=03538167-c078-4411-b95e-28869b30e037)

Attempted: rust-cbindgen

Partial log (click to expand)
```
[ 32%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/IntervalPartition.cpp.o
[ 32%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/IteratedDominanceFrontier.cpp.o
[ 32%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/LazyBranchProbabilityInfo.cpp.o
[ 32%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/LazyBlockFrequencyInfo.cpp.o
[ 32%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/LazyCallGraph.cpp.o
[ 32%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/LazyValueInfo.cpp.o
building of '/nix/store/c6y5nyc90yyf6grcyp6basd2xz54afmy-rustc-1.30.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qsi7vnllifj610ni78z3hs6j7rh3wibf-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kl5v5bspwjqh0b39242wycgd3ksyn01i-rust-cbindgen-0.6.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/kl5v5bspwjqh0b39242wycgd3ksyn01i-rust-cbindgen-0.6.3.drv' failed
```
