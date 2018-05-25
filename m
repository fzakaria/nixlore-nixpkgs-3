From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.6.0 -> 4.7.1
Date: Fri, 25 May 2018 11:30:56 +0000
Message-ID: <41068.c392024576@nixpkgs.nixlore.dev>
In-Reply-To: <41068@nixpkgs.nixlore.dev>
References: <41068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41068#issuecomment-392024576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41068&attempt_id=4fa4c495-125b-46e0-b962-23cd123b47ed)

Attempted: haskellPackages.sbvPlugin, haskellPackages.z3, haskellPackages.copilot-sbv, cryptol, haskellPackages.ntha, solc, dotnetPackages.Dafny, seth, dotnetPackages.Boogie, boogie, z3, haskellPackages.linearEqSolver, fstar, haskellPackages.cryptol, haskellPackages.sbv, cuter, haskellPackages.ez3, dafny, altcoins.seth

The following builds were skipped because they don't evaluate on x86_64-darwin: souper, tlaps, isabelle

Partial log (click to expand)
```
[ 67%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/TargetPassConfig.cpp.o
[ 67%] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/AArch64CallLowering.cpp.o
[ 68%] Building CXX object lib/Target/ARM/CMakeFiles/LLVMARMCodeGen.dir/ARMLoadStoreOptimizer.cpp.o
[ 68%] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/AArch64CleanupLocalDynamicTLSPass.cpp.o
[ 68%] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/AArch64CollectLOH.cpp.o
building of '/nix/store/dvfcr5b362ymixjjc4xcyvv7j877f89z-rustc-1.25.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/kn2f0scghqixqhh1zdkd6arl9wmyx0h5-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ijvnf82l6plcnvj9g5y1q8kmvisbf962-ethabi-4.1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9bklxn5fh10qkvl9kca7rlw0ygilaqwy-seth-0.6.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0sfjn8051k34yran0kzi9qf9cbvfjdw6-Boogie-unstable-2017-01-03.drv', '/nix/store/2d87z5dbcn6makyq0wqglx0m689w3mnk-Dafny-2.1.0.drv', '/nix/store/9bklxn5fh10qkvl9kca7rlw0ygilaqwy-seth-0.6.3.drv' failed
```
