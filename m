From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.11.0 -> 1.13.0
Date: Sun, 22 Jul 2018 22:09:10 +0000
Message-ID: <43962.c406900951@nixpkgs.nixlore.dev>
In-Reply-To: <43962@nixpkgs.nixlore.dev>
References: <43962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43962#issuecomment-406900951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43962&attempt_id=3fd4b656-04c9-4547-92d2-5d739b726709)

Attempted: rustup

Partial log (click to expand)
```
[ 69%] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/AArch64TargetObjectFile.cpp.o
[ 69%] Building CXX object lib/Target/PowerPC/CMakeFiles/LLVMPowerPCCodeGen.dir/PPCAsmPrinter.cpp.o
[ 69%] Building CXX object lib/Target/Mips/CMakeFiles/LLVMMipsCodeGen.dir/MipsHazardSchedule.cpp.o
[ 70%] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/AArch64TargetTransformInfo.cpp.o
[ 70%] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/AArch64SIMDInstrOpt.cpp.o
[ 70%] Building CXX object lib/Target/PowerPC/CMakeFiles/LLVMPowerPCCodeGen.dir/PPCBranchSelector.cpp.o
building of '/nix/store/qc43dfc0ch490vjyfadaw75q7wbhjhc0-rustc-1.27.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/s1fgb97wm3pvl5ji5jpl15jxvvirlvnv-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yr6bpjchxj149q5h634bbb8032b49nck-rustup-1.13.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/yr6bpjchxj149q5h634bbb8032b49nck-rustup-1.13.0.drv' failed
```
