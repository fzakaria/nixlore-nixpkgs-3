From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.7.6 -> 1.8.0
Date: Fri, 08 Jun 2018 18:06:45 +0000
Message-ID: <41706.c395842336@nixpkgs.nixlore.dev>
In-Reply-To: <41706@nixpkgs.nixlore.dev>
References: <41706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41706#issuecomment-395842336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41706&attempt_id=5aa3558a-3cb6-4bf3-bd59-838a60acef7d)

Attempted: harfbuzz

Partial log (click to expand)
```
[ 97%] Building CXX object unittests/IR/CMakeFiles/IRTests.dir/IntrinsicsTest.cpp.o
[ 97%] Building CXX object unittests/IR/CMakeFiles/IRTests.dir/LegacyPassManagerTest.cpp.o
[ 97%] Linking CXX executable OptionTests
[ 97%] Built target OptionTests
building of '/nix/store/f20yaqnn8a2rj0bls4djnzy96fp72xpp-llvm-6.0.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/1pmygms28sw6bsk5c3gbfjwh4x51bg4g-mesa-noglu-18.0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m25074pw7cmrlh88a42rgc4sa6yfznc9-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fqh42an3jify5lhyrvz2knwa6r0w8j1c-cairo-1.15.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gnnkjh5ar8xprv20wx6z8spfv313dbwk-harfbuzz-1.8.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gnnkjh5ar8xprv20wx6z8spfv313dbwk-harfbuzz-1.8.0.drv' failed
```
