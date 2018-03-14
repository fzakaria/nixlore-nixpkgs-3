From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm6: Build with support for the experimental WASM backend
Date: Wed, 14 Mar 2018 21:25:36 +0000
Message-ID: <37023.c373180150@nixpkgs.nixlore.dev>
In-Reply-To: <37023@nixpkgs.nixlore.dev>
References: <37023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37023#issuecomment-373180150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37023&attempt_id=0cf777d3-2421-480a-9dba-5873040304d9)

Attempted: llvm_6

Partial log (click to expand)
```
[ 94%] Building CXX object unittests/Linker/CMakeFiles/LinkerTests.dir/LinkModulesTest.cpp.o
[ 94%] Building CXX object unittests/ExecutionEngine/Orc/CMakeFiles/OrcJITTests.dir/RemoteObjectLayerTest.cpp.o
[ 94%] Building CXX object unittests/ExecutionEngine/Orc/CMakeFiles/OrcJITTests.dir/RPCUtilsTest.cpp.o
[ 94%] Building CXX object unittests/IR/CMakeFiles/IRTests.dir/CFGBuilder.cpp.o
[ 94%] Linking CXX executable LinkerTests
[ 94%] Built target LinkerTests
[ 94%] Building CXX object unittests/IR/CMakeFiles/IRTests.dir/ConstantRangeTest.cpp.o
[ 94%] Building CXX object unittests/IR/CMakeFiles/IRTests.dir/ConstantsTest.cpp.o
building of ‘/nix/store/vxxss5p0i358rvjwkr1snaa2y28rfash-llvm-6.0.0.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/vxxss5p0i358rvjwkr1snaa2y28rfash-llvm-6.0.0.drv’ failed
```
