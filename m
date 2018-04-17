From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.7 -> 2.4.8
Date: Tue, 17 Apr 2018 16:55:20 +0000
Message-ID: <39051.c382065961@nixpkgs.nixlore.dev>
In-Reply-To: <39051@nixpkgs.nixlore.dev>
References: <39051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39051#issuecomment-382065961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39051&attempt_id=95f5093f-495c-40e3-88dd-f99c64501eae)

Attempted: geoclue2

Partial log (click to expand)
```
[ 11%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/LowerEmuTLS.cpp.o
[ 11%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachineBasicBlock.cpp.o
[ 11%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachineBlockFrequencyInfo.cpp.o
[ 12%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachineBlockPlacement.cpp.o
building of '/nix/store/b7skk7hkp44hlvk087wsc4rjz902mhb7-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/i1nqppg1fvvgc772grvgpxii7wrc9a2s-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3gk25i7gi4njw6hpaawcdikjgyb3bps1-librsvg-2.42.3.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/airaylcj2zrryci39drgwrll7246rhik-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ymmlc2gwshscv6wdw83qd8pphp5g346i-geoclue-2.4.8.drv': 6 dependencies couldn't be built
error: build of '/nix/store/ymmlc2gwshscv6wdw83qd8pphp5g346i-geoclue-2.4.8.drv' failed
```
