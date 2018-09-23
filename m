From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Sun, 23 Sep 2018 19:48:04 +0000
Message-ID: <46888.c423842738@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-423842738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46888&attempt_id=7a806bb0-058c-4500-861e-3cc07feac47c)

Attempted: llvm_7

Partial log (click to expand)
```
[ 16%] Building CXX object lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/SelectionDAGPrinter.cpp.o
[ 16%] Building CXX object lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/SelectionDAGTargetInfo.cpp.o
[ 16%] Building CXX object lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/StatepointLowering.cpp.o
[ 16%] Building CXX object lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/TargetLowering.cpp.o
[ 16%] Linking CXX static library ../../libLLVMSelectionDAG.a
[ 16%] Built target LLVMSelectionDAG
Scanning dependencies of target LLVMAsmPrinter
[ 16%] Building CXX object lib/CodeGen/AsmPrinter/CMakeFiles/LLVMAsmPrinter.dir/AccelTable.cpp.o
building of '/nix/store/dvpaznlza7i1y1rj31qjlinsdhmywamm-llvm-7.0.0.drv' timed out after 3600 seconds
error: build of '/nix/store/dvpaznlza7i1y1rj31qjlinsdhmywamm-llvm-7.0.0.drv' failed
```
