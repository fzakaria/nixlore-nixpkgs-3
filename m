From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.17 -> 1.18
Date: Fri, 07 Sep 2018 11:20:07 +0000
Message-ID: <46285.c419409332@nixpkgs.nixlore.dev>
In-Reply-To: <46285@nixpkgs.nixlore.dev>
References: <46285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46285#issuecomment-419409332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46285&attempt_id=0b11b117-fa74-4148-95db-ee5beab230b6)

Attempted: gdbm

Partial log (click to expand)
```
[ 66%] Building CXX object lib/Target/NVPTX/CMakeFiles/LLVMNVPTXCodeGen.dir/NVPTXGenericToNVVM.cpp.o
[ 66%] Building CXX object lib/Target/NVPTX/CMakeFiles/LLVMNVPTXCodeGen.dir/NVPTXISelDAGToDAG.cpp.o
[ 66%] Building CXX object lib/Target/NVPTX/CMakeFiles/LLVMNVPTXCodeGen.dir/NVPTXISelLowering.cpp.o
building of '/nix/store/f2rac2dfd5bl72fdnjvbh34248svxdw2-llvm-5.0.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qacag152cd5sr40jzm41cgls14zl3fbs-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ls8ydnlmg18vrdaxhpy3zjxcgi576jm3-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z5lygi5n8a8sj2xpry24b0pzpq6gq7xg-clang-wrapper-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gl4smggdf3cb1mwd4nylrj6rcbg2chhz-stdenv-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/s8mn8zzl0l4c42wyh1hn766afnxrsj2c-gdbm-1.18.drv': 1 dependencies couldn't be built
error: build of '/nix/store/s8mn8zzl0l4c42wyh1hn766afnxrsj2c-gdbm-1.18.drv' failed
```
