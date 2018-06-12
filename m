From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport rust 1.26 from master.
Date: Tue, 12 Jun 2018 22:41:06 +0000
Message-ID: <41903.c396757381@nixpkgs.nixlore.dev>
In-Reply-To: <41903@nixpkgs.nixlore.dev>
References: <41903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41903#issuecomment-396757381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41903&attempt_id=9a8563d7-2566-4061-9709-f6d248049c00)

Attempted: rust_1_26.rustc

Partial log (click to expand)
```
[ 91%] Built target llvm-as
[ 91%] Building CXX object tools/bugpoint/CMakeFiles/bugpoint.dir/bugpoint.cpp.o
make[3]: Entering directory '/private/tmp/nix-build-rustc-1.26.2.drv-0/rustc-1.26.2-src/build/x86_64-apple-darwin/llvm/build'
Scanning dependencies of target llvm-bcanalyzer
make[3]: Leaving directory '/private/tmp/nix-build-rustc-1.26.2.drv-0/rustc-1.26.2-src/build/x86_64-apple-darwin/llvm/build'
make[3]: Entering directory '/private/tmp/nix-build-rustc-1.26.2.drv-0/rustc-1.26.2-src/build/x86_64-apple-darwin/llvm/build'
[ 91%] Building CXX object tools/llvm-bcanalyzer/CMakeFiles/llvm-bcanalyzer.dir/llvm-bcanalyzer.cpp.o
[ 91%] Building CXX object tools/dsymutil/CMakeFiles/llvm-dsymutil.dir/MachODebugMapParser.cpp.o
building of '/nix/store/xmiwjrp0yfhyq0f2f09p1qp685xa8j8y-rustc-1.26.2.drv' timed out after 1800 seconds
error: build of '/nix/store/xmiwjrp0yfhyq0f2f09p1qp685xa8j8y-rustc-1.26.2.drv' failed
```
