From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: 0.9.5 -> 0.10.0
Date: Tue, 20 Mar 2018 15:29:42 +0000
Message-ID: <37455.c374640846@nixpkgs.nixlore.dev>
In-Reply-To: <37455@nixpkgs.nixlore.dev>
References: <37455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37455#issuecomment-374640846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37455&attempt_id=6c585f09-b33f-406d-a8c2-9df84be8e929)

Attempted: jsonnet

Partial log (click to expand)
```
[ 40%] Building CXX object lib/Transforms/Utils/CMakeFiles/LLVMTransformUtils.dir/LoopUnroll.cpp.o
[ 40%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/TwoAddressInstructionPass.cpp.o
[ 40%] Building CXX object lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/ScheduleDAGRRList.cpp.o
[ 40%] Building CXX object lib/Transforms/Utils/CMakeFiles/LLVMTransformUtils.dir/LoopUnrollPeel.cpp.o
building of '/nix/store/9j14n0d4ganpr83b9q9xj74l6ac7myw1-emscripten-fastcomp-1.37.36.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/lh09z5g5vszwjynmd2bqrzm55n37lm53-emscripten-fastcomp-wrapper-1.37.36.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wy5521rrjskxrzaami3jfs78iaxzc7bb-emscriptenfastcomp.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lzc460h037pxar8gxbkrhjxcmkfq3gsh-emscripten-1.37.36.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lbc5bnhbd5m91qnn6bywyqgkxk29lpz2-jsonnet-0.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lbc5bnhbd5m91qnn6bywyqgkxk29lpz2-jsonnet-0.10.0.drv' failed
```
