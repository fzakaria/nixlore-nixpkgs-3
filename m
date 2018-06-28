From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1
Date: Thu, 28 Jun 2018 23:36:10 +0000
Message-ID: <42747.c401204214@nixpkgs.nixlore.dev>
In-Reply-To: <42747@nixpkgs.nixlore.dev>
References: <42747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42747#issuecomment-401204214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42747&attempt_id=36adf6e2-703f-41a2-b10e-34d716f6c475)

Attempted: llvm_6, clang_6

Partial log (click to expand)
```
[ 96%] Building CXX object unittests/IR/CMakeFiles/IRTests.dir/AttributesTest.cpp.o
[ 96%] Building CXX object unittests/ADT/CMakeFiles/ADTTests.dir/SparseSetTest.cpp.o
[ 96%] Building CXX object unittests/ADT/CMakeFiles/ADTTests.dir/StringExtrasTest.cpp.o
[ 96%] Building CXX object unittests/IR/CMakeFiles/IRTests.dir/BasicBlockTest.cpp.o
building of '/nix/store/dwzcx7bp27f5psldc6j2qnq4q3rn986i-llvm-6.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/rnbnvgbvnf8v5cp4p7l5z52wp1i3vr1k-clang-6.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ah94w877822sbmx1ni8qs563wmq5597q-clang-manpages-6.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jp0jj8y3w1gjr1jx73gw6j75b2hk98x7-compiler-rt-6.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0plf439x1g71d8xs5sb9zd8kppbj5az2-clang-wrapper-6.0.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/0plf439x1g71d8xs5sb9zd8kppbj5az2-clang-wrapper-6.0.1.drv', '/nix/store/dwzcx7bp27f5psldc6j2qnq4q3rn986i-llvm-6.0.1.drv' failed
```
