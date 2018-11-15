From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.4 -> 18.2.5
Date: Thu, 15 Nov 2018 20:32:31 +0000
Message-ID: <50423.c439180236@nixpkgs.nixlore.dev>
In-Reply-To: <50423@nixpkgs.nixlore.dev>
References: <50423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50423#issuecomment-439180236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50423&attempt_id=aaa30782-10e9-4dc8-8b0f-7b202493cebe)

Attempted: mesa

Partial log (click to expand)
```
[ 35%] Building CXX object lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/ExtractGV.cpp.o
[ 35%] Building CXX object lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/ForceFunctionAttrs.cpp.o
[ 35%] Building CXX object lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/FunctionAttrs.cpp.o
[ 35%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/LoopUnrollPass.cpp.o
[ 36%] Building CXX object lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/FunctionImport.cpp.o
[ 36%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/LoopUnswitch.cpp.o
[ 36%] Building CXX object lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/GlobalDCE.cpp.o
building of '/nix/store/avg79p2dnxzvnrnjw3imxv2j5p2ixv12-llvm-6.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/y2wjydvjw12hkr8x8xa2x1njaxccnz6r-mesa-noglu-18.2.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/y2wjydvjw12hkr8x8xa2x1njaxccnz6r-mesa-noglu-18.2.5.drv' failed
```
