From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Thu, 30 Aug 2018 14:41:38 +0000
Message-ID: <45744.c417344344@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-417344344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45744&attempt_id=2a5030fb-40c2-4725-966f-d37d34778f25)

Attempted: stdenv

Partial log (click to expand)
```
[ 70%] Building CXX object lib/Target/PowerPC/MCTargetDesc/CMakeFiles/LLVMPowerPCDesc.dir/PPCAsmBackend.cpp.o
[ 70%] Building CXX object lib/Target/PowerPC/MCTargetDesc/CMakeFiles/LLVMPowerPCDesc.dir/PPCMCTargetDesc.cpp.o
[ 70%] Building CXX object lib/Target/PowerPC/MCTargetDesc/CMakeFiles/LLVMPowerPCDesc.dir/PPCMCAsmInfo.cpp.o
[ 70%] Building CXX object lib/Target/PowerPC/MCTargetDesc/CMakeFiles/LLVMPowerPCDesc.dir/PPCMCCodeEmitter.cpp.o
building of '/nix/store/v3rayc1gcm67w3rj0j6x8s6fc05dhbn7-llvm-5.0.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/y3caw9880yx2xa4xrsfjrh3j5536fmhg-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/930n00mwd76shirp1i2yjkdzyv55ha07-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d6lmhjmyamcmfq852qnglhs61cgb7m9x-clang-wrapper-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5kj3v6whs8vq27hy92pa0dhkk3w7zdhk-stdenv-darwin.drv': 4 dependencies couldn't be built
error: build of '/nix/store/5kj3v6whs8vq27hy92pa0dhkk3w7zdhk-stdenv-darwin.drv' failed
```
