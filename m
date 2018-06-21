From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_6: add patch to fix missing header
Date: Thu, 21 Jun 2018 17:17:50 +0000
Message-ID: <42332.c399179164@nixpkgs.nixlore.dev>
In-Reply-To: <42332@nixpkgs.nixlore.dev>
References: <42332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42332#issuecomment-399179164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42332&attempt_id=d4997612-f666-4c3f-872f-73919f242054)

Attempted: llvm_6

Partial log (click to expand)
```
[ 96%] Building CXX object unittests/MI/CMakeFiles/MITests.dir/LiveIntervalTest.cpp.o
[ 96%] Linking CXX executable MCTests
[ 96%] Building CXX object unittests/IR/CMakeFiles/IRTests.dir/ConstantRangeTest.cpp.o
[ 96%] Built target MCTests
Scanning dependencies of target ObjectTests
[ 96%] Building CXX object unittests/Object/CMakeFiles/ObjectTests.dir/SymbolSizeTest.cpp.o
[ 96%] Building CXX object unittests/Object/CMakeFiles/ObjectTests.dir/SymbolicFileTest.cpp.o
[ 96%] Building CXX object unittests/IR/CMakeFiles/IRTests.dir/ConstantsTest.cpp.o
building of '/nix/store/3qbngq9albfh3x4s99xkxxcl4x052fnd-llvm-6.0.0.drv' timed out after 1800 seconds
error: build of '/nix/store/3qbngq9albfh3x4s99xkxxcl4x052fnd-llvm-6.0.0.drv' failed
```
