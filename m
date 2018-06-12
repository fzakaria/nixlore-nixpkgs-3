From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport rust 1.26 from master.
Date: Tue, 12 Jun 2018 22:52:06 +0000
Message-ID: <41903.c396759506@nixpkgs.nixlore.dev>
In-Reply-To: <41903@nixpkgs.nixlore.dev>
References: <41903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41903#issuecomment-396759506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41903&attempt_id=96d7de1c-deef-43e8-9028-2eb2f20ffd1b)

Attempted: rust_1_26.cargo

Partial log (click to expand)
```
[ 25%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/GVNSink.cpp.o
[ 25%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/IVUsersPrinter.cpp.o
[ 25%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/InductiveRangeCheckElimination.cpp.o
[ 25%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/IndVarSimplify.cpp.o
[ 25%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/InferAddressSpaces.cpp.o
[ 25%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/JumpThreading.cpp.o
[ 25%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/LICM.cpp.o
building of '/nix/store/bcxami7klqlzrdjjan6clnqsin6zrbfb-rustc-1.26.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/cnnlrfixcczr1mwkm0mppbi8kw4mmwv1-cargo-1.26.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cnnlrfixcczr1mwkm0mppbi8kw4mmwv1-cargo-1.26.2.drv' failed
```
