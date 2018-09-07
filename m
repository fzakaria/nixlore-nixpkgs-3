From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.4 -> 7.6.6
Date: Fri, 07 Sep 2018 13:27:12 +0000
Message-ID: <46253.c419438816@nixpkgs.nixlore.dev>
In-Reply-To: <46253@nixpkgs.nixlore.dev>
References: <46253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46253#issuecomment-419438816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46253&attempt_id=90d7f909-ae23-4cc3-9678-134a9afcb0b1)

Attempted: libatomic_ops

Partial log (click to expand)
```
[ 66%] Building CXX object lib/Target/NVPTX/CMakeFiles/LLVMNVPTXCodeGen.dir/NVPTXAsmPrinter.cpp.o
[ 66%] Building CXX object lib/Target/NVPTX/CMakeFiles/LLVMNVPTXCodeGen.dir/NVPTXAssignValidGlobalNames.cpp.o
[ 66%] Building CXX object lib/Target/NVPTX/CMakeFiles/LLVMNVPTXCodeGen.dir/NVPTXFrameLowering.cpp.o
building of '/nix/store/f2rac2dfd5bl72fdnjvbh34248svxdw2-llvm-5.0.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qacag152cd5sr40jzm41cgls14zl3fbs-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ls8ydnlmg18vrdaxhpy3zjxcgi576jm3-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z5lygi5n8a8sj2xpry24b0pzpq6gq7xg-clang-wrapper-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gl4smggdf3cb1mwd4nylrj6rcbg2chhz-stdenv-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/2adzxgyzvm4101i6rpqy65mx2iwjxqwv-libatomic_ops-7.6.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2adzxgyzvm4101i6rpqy65mx2iwjxqwv-libatomic_ops-7.6.6.drv' failed
```
