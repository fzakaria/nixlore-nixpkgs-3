From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-stable: 0.1.2 -> 0.1.3
Date: Thu, 14 Jun 2018 07:11:24 +0000
Message-ID: <41972.c397194968@nixpkgs.nixlore.dev>
In-Reply-To: <41972@nixpkgs.nixlore.dev>
References: <41972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41972#issuecomment-397194968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41972&attempt_id=78d36d67-954d-43bc-83f8-fa1b18929aaf)

Attempted: pony-stable

Partial log (click to expand)
```
[ 34%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/SILowerI1Copies.cpp.o
[ 34%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/SIMachineFunctionInfo.cpp.o
[ 34%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/SIMachineScheduler.cpp.o
[ 34%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/SIRegisterInfo.cpp.o
[ 34%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/SIShrinkInstructions.cpp.o
[ 34%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/SITypeRewriter.cpp.o
building of '/nix/store/ilrzrjhwf9rjlnd13r1gkkh75psfrb7b-llvm-3.9.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/q3qz292v9wakywvxdm8rlncji0srv95a-ponyc-0.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/97xxwcd5pcxi6s982brjz0gfsl427m95-pony-stable-0.1.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/97xxwcd5pcxi6s982brjz0gfsl427m95-pony-stable-0.1.3.drv' failed
```
