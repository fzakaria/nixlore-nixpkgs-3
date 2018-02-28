From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.10.08 -> 6.12.06
Date: Wed, 28 Feb 2018 04:22:25 +0000
Message-ID: <36001.c369117130@nixpkgs.nixlore.dev>
In-Reply-To: <36001@nixpkgs.nixlore.dev>
References: <36001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36001#issuecomment-369117130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36001&attempt_id=c9f65b2f-e0e4-44bc-9773-afce7974808b)

Partial log (click to expand)
```
[ 43%] Built target LLVMScalarOpts
Scanning dependencies of target LLVMipo
[ 43%] Building CXX object interpreter/llvm/src/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/AlwaysInliner.cpp.o
[ 43%] Building CXX object interpreter/llvm/src/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/ArgumentPromotion.cpp.o
[ 43%] Building CXX object interpreter/llvm/src/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/BarrierNoopPass.cpp.o
[ 43%] Building CXX object interpreter/llvm/src/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/ConstantMerge.cpp.o
[ 43%] Building CXX object interpreter/llvm/src/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/CrossDSOCFI.cpp.o
[ 43%] Building CXX object interpreter/llvm/src/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/DeadArgumentElimination.cpp.o
building of '/nix/store/ahwv99dlipy5prq7qa2zm1h1gsakn924-root-6.12.06.drv' timed out after 1800 seconds
error: build of '/nix/store/ahwv99dlipy5prq7qa2zm1h1gsakn924-root-6.12.06.drv' failed
```
