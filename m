From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loc: enable darwin build
Date: Sat, 27 Oct 2018 09:49:38 +0000
Message-ID: <49224.c433606756@nixpkgs.nixlore.dev>
In-Reply-To: <49224@nixpkgs.nixlore.dev>
References: <49224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49224#issuecomment-433606756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49224&attempt_id=0dc05a69-46e1-4207-a1f8-57a07c2e5bd2)

Attempted: loc

Partial log (click to expand)
```
Scanning dependencies of target LLVMARMAsmParser
make[3]: Leaving directory '/build/rustc-1.30.0-src/build/x86_64-unknown-linux-gnu/llvm/build'
make[3]: Entering directory '/build/rustc-1.30.0-src/build/x86_64-unknown-linux-gnu/llvm/build'
[ 62%] Building CXX object lib/Target/ARM/AsmParser/CMakeFiles/LLVMARMAsmParser.dir/ARMAsmParser.cpp.o
[ 62%] Building CXX object lib/Target/ARM/CMakeFiles/LLVMARMCodeGen.dir/ARMCodeGenPrepare.cpp.o
[ 62%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86FloatingPoint.cpp.o
building of '/nix/store/j1yzzw5jg9dpxlrcp5mj8awfgh755byb-rustc-1.30.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/amvxhnkmn7szrbgp5k6zrd9nrms8i7cj-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n84pk2ad4llpfw2d6wndgv2v0419nlr7-loc-0.4.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/n84pk2ad4llpfw2d6wndgv2v0419nlr7-loc-0.4.1.drv' failed
```
