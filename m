From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimagekit: init at 20180727
Date: Mon, 06 Aug 2018 11:54:13 +0000
Message-ID: <44520.c410683155@nixpkgs.nixlore.dev>
In-Reply-To: <44520@nixpkgs.nixlore.dev>
References: <44520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44520#issuecomment-410683155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44520&attempt_id=219cbc0d-01d4-4ccf-93b6-fec6328801f8)

Attempted: appimagekit

Partial log (click to expand)
```
[ 15%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/TargetRegisterInfo.cpp.o
[ 15%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/TargetSchedule.cpp.o
[ 15%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/TargetSubtargetInfo.cpp.o
[ 15%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/TwoAddressInstructionPass.cpp.o
building of '/nix/store/vff81n3cngba2ff4h19x0m77rb8ad276-llvm-6.0.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/q0gpscjwykqmra28r3zk05y57jlvh4mn-mesa-noglu-18.1.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8yjsqaqr21zlhc1d3hw5v8762xba1gd9-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/710vqvygw8six7aw8sbla2ap2c44mxbx-cairo-1.15.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j2p8fa11v14vmzsknhyji0sb8zi9sfhn-appimagekit-20180727.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j2p8fa11v14vmzsknhyji0sb8zi9sfhn-appimagekit-20180727.drv' failed
```
