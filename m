From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ispc: llvm_4 -> llvm_6, fix luxcorerender
Date: Wed, 04 Jul 2018 04:54:33 +0000
Message-ID: <42977.c402362755@nixpkgs.nixlore.dev>
In-Reply-To: <42977@nixpkgs.nixlore.dev>
References: <42977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42977#issuecomment-402362755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42977&attempt_id=c4e442dd-db0e-4b80-b6ec-11af4e4ae34f)

Attempted: llvm_6

The following builds were skipped because they don't evaluate on x86_64-darwin: ispc, luxcorerender

Partial log (click to expand)
```
[ 18%] Building CXX object lib/Transforms/Utils/CMakeFiles/LLVMTransformUtils.dir/BasicBlockUtils.cpp.o
[ 18%] Building CXX object lib/Transforms/Utils/CMakeFiles/LLVMTransformUtils.dir/BreakCriticalEdges.cpp.o
[ 18%] Building CXX object lib/Transforms/Utils/CMakeFiles/LLVMTransformUtils.dir/BuildLibCalls.cpp.o
[ 18%] Building CXX object lib/Transforms/Utils/CMakeFiles/LLVMTransformUtils.dir/BypassSlowDivision.cpp.o
[ 18%] Building CXX object lib/Transforms/Utils/CMakeFiles/LLVMTransformUtils.dir/CallPromotionUtils.cpp.o
[ 18%] Building CXX object lib/Transforms/Utils/CMakeFiles/LLVMTransformUtils.dir/CloneFunction.cpp.o
[ 18%] Building CXX object lib/Transforms/Utils/CMakeFiles/LLVMTransformUtils.dir/CloneModule.cpp.o
[ 18%] Building CXX object lib/Transforms/Utils/CMakeFiles/LLVMTransformUtils.dir/CodeExtractor.cpp.o
building of '/nix/store/a18w74mmgsh9ak34a09xd0x4sr91jd2g-llvm-6.0.0.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/a18w74mmgsh9ak34a09xd0x4sr91jd2g-llvm-6.0.0.drv' failed
```
