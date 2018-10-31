From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Wed, 31 Oct 2018 00:34:26 +0000
Message-ID: <48734.c434519863@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-434519863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=5642225d-c648-4186-8ed0-e214a931fe21)

Attempted: cairo, nghttp2

Partial log (click to expand)
```
[ 96%] Building CXX object unittests/ADT/CMakeFiles/ADTTests.dir/StringSwitchTest.cpp.o
[ 96%] Building CXX object unittests/ExecutionEngine/MCJIT/CMakeFiles/MCJITTests.dir/MCJITMultipleModuleTest.cpp.o
[ 96%] Building CXX object unittests/ADT/CMakeFiles/ADTTests.dir/TinyPtrVectorTest.cpp.o
[ 96%] Building CXX object unittests/ExecutionEngine/Orc/CMakeFiles/OrcJITTests.dir/OrcTestCommon.cpp.o
[ 96%] Building CXX object unittests/ExecutionEngine/Orc/CMakeFiles/OrcJITTests.dir/QueueChannel.cpp.o
building of '/nix/store/1sh3fjwk6757cz9z4kii3m7pin5xg4dg-llvm-6.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/gp8pj2xzq14jqbxhzhnm1zslhczpiyxa-mesa-noglu-18.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jxljw3bvg36hn5rkqvgngh7xh3pjy5qf-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3rzinn4rgrsrjhcdzvhy9z6ki5hdzmaz-cairo-1.16.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3rzinn4rgrsrjhcdzvhy9z6ki5hdzmaz-cairo-1.16.0.drv' failed
```
