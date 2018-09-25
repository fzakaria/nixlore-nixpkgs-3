From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.15.12 -> 1.15.14
Date: Tue, 25 Sep 2018 17:49:59 +0000
Message-ID: <47327.c424438767@nixpkgs.nixlore.dev>
In-Reply-To: <47327@nixpkgs.nixlore.dev>
References: <47327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47327#issuecomment-424438767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47327&attempt_id=7f5a50a5-7f3a-45cb-a0dd-470346e08d39)

Attempted: cairo

Partial log (click to expand)
```
Scanning dependencies of target LLVMGlobalISel
[ 17%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/CallLowering.cpp.o
[ 17%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/GlobalISel.cpp.o
[ 18%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/IRTranslator.cpp.o
[ 18%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/InstructionSelect.cpp.o
building of '/nix/store/n1dwpcsjywxj0f9z3zrv5x980234914j-llvm-6.0.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/iwk5mazfapbxj8lhkr96kicrc7jgv154-mesa-noglu-18.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9d01dp977csp74yfjvmvvlwb2w85llfw-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qgj3xhkrhlsplgplbyhyivm581aci7xz-cairo-1.15.14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qgj3xhkrhlsplgplbyhyivm581aci7xz-cairo-1.15.14.drv' failed
```
