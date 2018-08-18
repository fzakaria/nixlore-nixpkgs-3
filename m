From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.8.2 -> 1.8.8
Date: Sat, 18 Aug 2018 11:41:38 +0000
Message-ID: <45224.c414052150@nixpkgs.nixlore.dev>
In-Reply-To: <45224@nixpkgs.nixlore.dev>
References: <45224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45224#issuecomment-414052150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45224&attempt_id=4453648e-5dcd-4957-9478-afd6f6130af7)

Attempted: harfbuzz

Partial log (click to expand)
```
[ 36%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/LICM.cpp.o
[ 36%] Building CXX object lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/PruneEH.cpp.o
[ 36%] Building CXX object lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/SampleProfile.cpp.o
[ 36%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/LoopAccessAnalysisPrinter.cpp.o
building of '/nix/store/3gwfk0wmxksdq96scdp9rwv5hqfhrk0c-llvm-6.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/m3wdcv3zv066qzrn2s1i01mcidi2jwpg-mesa-noglu-18.1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/npqmniz2p1lh8yrs8iclzml959qqp4jw-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/krxmc7fp2qawvqfy3pwbpix3irqmqxx0-cairo-1.15.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qcx419r2vk81f96qshql27n2pg0l0lnq-harfbuzz-1.8.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qcx419r2vk81f96qshql27n2pg0l0lnq-harfbuzz-1.8.8.drv' failed
```
