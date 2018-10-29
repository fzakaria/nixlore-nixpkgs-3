From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages: 5 -> 7 on Linux, keep Darwin at 5 until fixed
Date: Mon, 29 Oct 2018 16:16:39 +0000
Message-ID: <49402.c433974119@nixpkgs.nixlore.dev>
In-Reply-To: <49402@nixpkgs.nixlore.dev>
References: <49402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49402#issuecomment-433974119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49402&attempt_id=b948024c-3a79-4428-8b19-240d7ef7865d)

Attempted: mesa

Partial log (click to expand)
```
[ 81%] Building CXX object tools/llvm-dwp/CMakeFiles/llvm-dwp.dir/llvm-dwp.cpp.o
[ 81%] Building CXX object tools/llvm-cov/CMakeFiles/llvm-cov.dir/SourceCoverageViewHTML.cpp.o
[ 81%] Linking CXX executable ../../bin/llvm-dis
[ 81%] Built target llvm-dis
Scanning dependencies of target llvm-exegesis
[ 81%] Building CXX object tools/llvm-exegesis/CMakeFiles/llvm-exegesis.dir/llvm-exegesis.cpp.o
[ 81%] Linking CXX executable ../../bin/llvm-dwarfdump
building of '/nix/store/4sr7h8y8qx109f1hnm73blxd7nhhrfxw-llvm-7.0.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/bfnnlly2dbsnipss189l1kyfadym3m2x-mesa-noglu-18.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bfnnlly2dbsnipss189l1kyfadym3m2x-mesa-noglu-18.2.2.drv' failed
```
