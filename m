From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Wed, 19 Sep 2018 13:50:49 +0000
Message-ID: <46888.c422811465@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-422811465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46888&attempt_id=21a74458-3daa-4359-9bcf-b6c99e017237)

Attempted: llvm_7, clang_7

Partial log (click to expand)
```
[ 26%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/AliasAnalysisEvaluator.cpp.o
[ 27%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/AliasAnalysisSummary.cpp.o
[ 27%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/AliasSetTracker.cpp.o
[ 27%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/Analysis.cpp.o
[ 27%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/AssumptionCache.cpp.o
building of '/nix/store/k8nh0xgag0ss4959qqaq9p4x70015vav-llvm-7.0.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/i9jggy1llh1r8k2g809zxpjsg8j86r28-clang-7.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yjsf3wj5x7n621js4wixnspgvql11m5n-compiler-rt-7.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bf2lf6lrbnnlmh5wq875asm13pkclbjd-clang-wrapper-7.0.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/bf2lf6lrbnnlmh5wq875asm13pkclbjd-clang-wrapper-7.0.0.drv', '/nix/store/k8nh0xgag0ss4959qqaq9p4x70015vav-llvm-7.0.0.drv' failed
```
