From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix sha256 for 3.2.3
Date: Sun, 28 Oct 2018 07:30:58 +0000
Message-ID: <49322.c433683135@nixpkgs.nixlore.dev>
In-Reply-To: <49322@nixpkgs.nixlore.dev>
References: <49322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49322#issuecomment-433683135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49322&attempt_id=bd7ca8b9-6f05-4434-86c8-a3903fcbc680)

Attempted: electrum

Partial log (click to expand)
```
[ 63%] Building CXX object lib/Target/ARM/CMakeFiles/LLVMARMCodeGen.dir/A15SDOptimizer.cpp.o
[ 63%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86InstrFoldTables.cpp.o
[ 63%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86InstrInfo.cpp.o
building of '/nix/store/j1yzzw5jg9dpxlrcp5mj8awfgh755byb-rustc-1.30.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/amvxhnkmn7szrbgp5k6zrd9nrms8i7cj-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s45nfy009nwq82bh7k6440z6q1ga7d82-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/37cpvjdlbdyqrakhpjkbdyyl33d7jy67-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4j9x4ixdn8881shgzvas7zl342z76bhy-zbar-0.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0d5ksc31h6x8pqxwrjcr5vq12fq8nsg4-electrum-3.2.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0d5ksc31h6x8pqxwrjcr5vq12fq8nsg4-electrum-3.2.3.drv' failed
```
