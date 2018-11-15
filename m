From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.4 -> 18.2.5
Date: Thu, 15 Nov 2018 20:08:25 +0000
Message-ID: <50423.c439173400@nixpkgs.nixlore.dev>
In-Reply-To: <50423@nixpkgs.nixlore.dev>
References: <50423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50423#issuecomment-439173400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50423&attempt_id=48d121ed-eed8-4347-8304-7b9e8cd7cfde)

Attempted: mesa

Partial log (click to expand)
```
[ 97%] Building CXX object unittests/BinaryFormat/CMakeFiles/BinaryFormatTests.dir/DwarfTest.cpp.o
[ 97%] Building CXX object unittests/IR/CMakeFiles/IRTests.dir/InstructionsTest.cpp.o
[ 97%] Building CXX object unittests/BinaryFormat/CMakeFiles/BinaryFormatTests.dir/TestFileMagic.cpp.o
[ 97%] Linking CXX executable BinaryFormatTests
[ 97%] Built target BinaryFormatTests
Scanning dependencies of target ObjectYAMLTests
[ 97%] Building CXX object unittests/ObjectYAML/CMakeFiles/ObjectYAMLTests.dir/YAMLTest.cpp.o
building of '/nix/store/avg79p2dnxzvnrnjw3imxv2j5p2ixv12-llvm-6.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/y2wjydvjw12hkr8x8xa2x1njaxccnz6r-mesa-noglu-18.2.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/y2wjydvjw12hkr8x8xa2x1njaxccnz6r-mesa-noglu-18.2.5.drv' failed
```
