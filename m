From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfitter: runtime fixes
Date: Thu, 18 Oct 2018 19:22:44 +0000
Message-ID: <48675.c431130991@nixpkgs.nixlore.dev>
In-Reply-To: <48675@nixpkgs.nixlore.dev>
References: <48675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48675#issuecomment-431130991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48675&attempt_id=b3ca6135-ca9f-47f4-b2f1-d53721e71e87)

Attempted: qcdnum, xfitter

Partial log (click to expand)
```
[ 53%] Building CXX object interpreter/llvm/src/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/CallingConvLower.cpp.o
[ 53%] Building CXX object interpreter/llvm/src/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/CodeGen.cpp.o
[ 53%] Building CXX object interpreter/llvm/src/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/CodeGenPrepare.cpp.o
[ 53%] Building CXX object interpreter/llvm/src/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/CountingFunctionInserter.cpp.o
[ 53%] Building CXX object interpreter/llvm/src/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/CriticalAntiDepBreaker.cpp.o
[ 53%] Building CXX object interpreter/llvm/src/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/DeadMachineInstructionElim.cpp.o
building of '/nix/store/s99pnhs8f32r4c2a0426dvkgcysd1k7v-root-6.12.06.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/4h0l75cs4i5ishra4m2fn9kbkq0qj2gc-apfelgrid-1.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ddd9qxhqlmaw296vg5125zpnvknr5xc9-xfitter-2.0.0.drv': 9 dependencies couldn't be built
error: build of '/nix/store/d3gv26dggr21qyk7p5sjks091ppapz3v-QCDNUM-17-01-13.drv', '/nix/store/ddd9qxhqlmaw296vg5125zpnvknr5xc9-xfitter-2.0.0.drv' failed
```
