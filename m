From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm 6: init
Date: Thu, 01 Feb 2018 06:49:26 +0000
Message-ID: <34457.c362174662@nixpkgs.nixlore.dev>
In-Reply-To: <34457@nixpkgs.nixlore.dev>
References: <34457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34457#issuecomment-362174662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34457&attempt_id=none)

Partial log (click to expand)
```
[ 19%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/InstructionSimplify.cpp.o
[ 19%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/Interval.cpp.o
[ 19%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/IntervalPartition.cpp.o
building of '/nix/store/6sxf163jcv8cam64iv64dj0pc5jhz0g3-llvm-6.0.0rc1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/pkkf8vz9gxjbd064w8jz3z5mhc5zx2y0-clang-6.0.0rc1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/66swviph1yyx87n8kp0wg43d2s105lyj-clang-manpages-6.0.0rc1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x3i2pb5vn93bc3alvj5rg6vhavpi5l8g-lld-6.0.0rc1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1dfaybl6hm8p12mqbids4lz6aqbivg42-clang-wrapper-6.0.0rc1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nkx8mn730kg13wx16vqf7wfp13javjwg-lldb-6.0.0rc1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1dfaybl6hm8p12mqbids4lz6aqbivg42-clang-wrapper-6.0.0rc1.drv', '/nix/store/nkx8mn730kg13wx16vqf7wfp13javjwg-lldb-6.0.0rc1.drv', '/nix/store/x3i2pb5vn93bc3alvj5rg6vhavpi5l8g-lld-6.0.0rc1.drv' failed
```
