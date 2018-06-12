From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport rust 1.26 from master.
Date: Tue, 12 Jun 2018 22:47:02 +0000
Message-ID: <41903.c396758559@nixpkgs.nixlore.dev>
In-Reply-To: <41903@nixpkgs.nixlore.dev>
References: <41903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41903#issuecomment-396758559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41903&attempt_id=ab459f67-a785-494a-b17a-1b46f09ad9df)

Attempted: rust_1_26.cargo

Partial log (click to expand)
```
make[3]: Entering directory '/build/rustc-1.26.2-src/build/x86_64-unknown-linux-gnu/llvm/build'
[ 74%] Building CXX object lib/Target/MSP430/CMakeFiles/LLVMMSP430CodeGen.dir/MSP430BranchSelector.cpp.o
[ 74%] Building CXX object lib/Target/PowerPC/CMakeFiles/LLVMPowerPCCodeGen.dir/PPCTLSDynamicCall.cpp.o
[ 74%] Building CXX object lib/Target/PowerPC/CMakeFiles/LLVMPowerPCCodeGen.dir/PPCVSXCopy.cpp.o
[ 74%] Building CXX object lib/Target/PowerPC/CMakeFiles/LLVMPowerPCCodeGen.dir/PPCReduceCRLogicals.cpp.o
[ 74%] Building CXX object lib/Target/MSP430/CMakeFiles/LLVMMSP430CodeGen.dir/MSP430ISelDAGToDAG.cpp.o
[ 74%] Building CXX object lib/Target/PowerPC/CMakeFiles/LLVMPowerPCCodeGen.dir/PPCVSXFMAMutate.cpp.o
building of '/nix/store/0rqsqi2mhbl45d8nrjhbpjb110gz569w-rustc-1.26.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/ip3prwx1ym3980bs3kcnifjvqywvw598-cargo-1.26.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ip3prwx1ym3980bs3kcnifjvqywvw598-cargo-1.26.2.drv' failed
```
