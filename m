From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: Wrap with nix-env in PATH
Date: Wed, 28 Nov 2018 06:32:45 +0000
Message-ID: <51165.c442335756@nixpkgs.nixlore.dev>
In-Reply-To: <51165@nixpkgs.nixlore.dev>
References: <51165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51165#issuecomment-442335756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51165&attempt_id=cc507ca3-2905-4a5e-bf18-092cccbd8e99)

Attempted: nix-index

Partial log (click to expand)
```
[ 30%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/BlockFrequencyInfo.cpp.o
[ 30%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/BlockFrequencyInfoImpl.cpp.o
[ 30%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/BranchProbabilityInfo.cpp.o
[ 30%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/CFG.cpp.o
[ 30%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/CFGPrinter.cpp.o
[ 30%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/CFLAndersAliasAnalysis.cpp.o
building of '/nix/store/awxnkzy6ls7ki8s7n12bw1qf15hkc9lw-rustc-1.30.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/pn1d764lcjqmyy6hjick36yawify5pd3-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r3vyamga2f1jy1npglr1rmb60b0d483p-nix-index-0.1.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/r3vyamga2f1jy1npglr1rmb60b0d483p-nix-index-0.1.2.drv' failed
```
