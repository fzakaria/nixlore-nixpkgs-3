From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.10.08 -> 6.12.06
Date: Wed, 28 Feb 2018 05:03:07 +0000
Message-ID: <36001.c369122547@nixpkgs.nixlore.dev>
In-Reply-To: <36001@nixpkgs.nixlore.dev>
References: <36001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36001#issuecomment-369122547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36001&attempt_id=a6d6172c-dbd9-4084-ac79-a491d7a88687)

Partial log (click to expand)
```
[ 59%] Building CXX object interpreter/llvm/src/lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/LegalizeFloatTypes.cpp.o
[ 59%] Building CXX object interpreter/llvm/src/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/LiveRegUnits.cpp.o
[ 59%] Building CXX object interpreter/llvm/src/lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/LegalizeIntegerTypes.cpp.o
[ 59%] Building CXX object interpreter/llvm/src/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/LiveStackAnalysis.cpp.o
[ 59%] Building CXX object interpreter/llvm/src/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/LiveVariables.cpp.o
[ 59%] Building CXX object interpreter/llvm/src/lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/LegalizeTypes.cpp.o
[ 59%] Building CXX object interpreter/llvm/src/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/LLVMTargetMachine.cpp.o
[ 59%] Building CXX object interpreter/llvm/src/lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/LegalizeTypesGeneric.cpp.o
building of ‘/nix/store/3n9zrh3vgjq1j0h8icnpz46lh0fgcp0n-root-6.12.06.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/3n9zrh3vgjq1j0h8icnpz46lh0fgcp0n-root-6.12.06.drv’ failed
```
