From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.18 -> 2.42.0
Date: Sun, 28 Jan 2018 04:25:02 +0000
Message-ID: <34083.r92043030@nixpkgs.nixlore.dev>
In-Reply-To: <34083@nixpkgs.nixlore.dev>
References: <34083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34083#pullrequestreview-92043030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
[ 41%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/BlockFrequencyInfoImpl.cpp.o
[ 41%] Building CXX object lib/Object/CMakeFiles/LLVMObject.dir/ModuleSummaryIndexObjectFile.cpp.o
[ 41%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/LoopRerollPass.cpp.o
[ 41%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/LoopRotation.cpp.o
[ 41%] Building CXX object lib/Object/CMakeFiles/LLVMObject.dir/ModuleSymbolTable.cpp.o
[ 41%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/BranchProbabilityInfo.cpp.o
building of '/nix/store/k82mv5irf0z1i1fy2yja4gdvm7fdw5jz-rustc-1.22.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/y1p00gkkbmd8n0q2yz9913vapfvcbzm9-cargo-0.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mqfxjlqz52xrvp5w92ds0gcb6878dlz8-librsvg-2.42.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/mqfxjlqz52xrvp5w92ds0gcb6878dlz8-librsvg-2.42.0.drv' failed
```
Full log: https://logs.nix.gsc.io/?key=nixos/nixpkgs.34083
