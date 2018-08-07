From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: 0.97.3 -> 1.00.0
Date: Tue, 07 Aug 2018 06:46:33 +0000
Message-ID: <44592.c410951627@nixpkgs.nixlore.dev>
In-Reply-To: <44592@nixpkgs.nixlore.dev>
References: <44592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44592#issuecomment-410951627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44592&attempt_id=c418e3f0-4d3e-4402-a131-266f34a4a641)

Attempted: vkquake

Partial log (click to expand)
```
[ 15%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/TargetRegisterInfo.cpp.o
[ 15%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/TargetSchedule.cpp.o
[ 15%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/TargetSubtargetInfo.cpp.o
[ 15%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/TwoAddressInstructionPass.cpp.o
building of '/nix/store/vff81n3cngba2ff4h19x0m77rb8ad276-llvm-6.0.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/q0gpscjwykqmra28r3zk05y57jlvh4mn-mesa-noglu-18.1.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8yjsqaqr21zlhc1d3hw5v8762xba1gd9-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bwm9f3hg8gcvka4ab8jyhmg260fizsqa-SDL2-2.0.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/72j0wq3q07lzgkzv690xznb7d11mpcsy-vkquake-1.00.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/72j0wq3q07lzgkzv690xznb7d11mpcsy-vkquake-1.00.0.drv' failed
```
