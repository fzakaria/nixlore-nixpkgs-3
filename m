From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Wed, 05 Sep 2018 22:06:17 +0000
Message-ID: <46108.c418897076@nixpkgs.nixlore.dev>
In-Reply-To: <46108@nixpkgs.nixlore.dev>
References: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108#issuecomment-418897076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46108&attempt_id=44b26f20-000f-4aed-b259-a5d586589c1f)

Attempted: stdenv

Partial log (click to expand)
```
[ 56%] Building CXX object lib/Target/Hexagon/CMakeFiles/LLVMHexagonCodeGen.dir/HexagonCFGOptimizer.cpp.o
[ 57%] Building CXX object lib/Target/Hexagon/CMakeFiles/LLVMHexagonCodeGen.dir/HexagonCommonGEP.cpp.o
[ 57%] Building CXX object lib/Target/Hexagon/CMakeFiles/LLVMHexagonCodeGen.dir/HexagonConstPropagation.cpp.o
[ 57%] Building CXX object lib/Target/Hexagon/CMakeFiles/LLVMHexagonCodeGen.dir/HexagonCopyToCombine.cpp.o
building of '/nix/store/dzbnwpxv7xwhr2yicsd44ax9mxmpa5rd-llvm-5.0.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/838bnnmcj14kibbfr7z3w0yvyik5nd8k-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3f0agwbd4842fvhck86hl4c4kydp2zxz-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/724bry6jw2a8vb0abq6gxr4l82jg0cad-clang-wrapper-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z9xdq92n2p9hbzkq1zqdj0fw5gni020d-stdenv-darwin.drv': 4 dependencies couldn't be built
error: build of '/nix/store/z9xdq92n2p9hbzkq1zqdj0fw5gni020d-stdenv-darwin.drv' failed
```
