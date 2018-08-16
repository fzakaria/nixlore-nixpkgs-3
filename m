From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] openssl 1.0.2p & 1.1.0i
Date: Thu, 16 Aug 2018 18:01:22 +0000
Message-ID: <45082.c413633310@nixpkgs.nixlore.dev>
In-Reply-To: <45082@nixpkgs.nixlore.dev>
References: <45082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413633310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45082&attempt_id=82c238a0-aaf9-49f2-a561-4757e2cfea4c)

Attempted: openssl_1_0_2, openssl_1_1_0

The following builds were skipped because they don't evaluate on x86_64-darwin: tor

Partial log (click to expand)
```
[ 25%] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCObjectFileInfo.cpp.o
[ 25%] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCObjectStreamer.cpp.o
building of '/nix/store/r4xmpsgxnwxg8n05ciajgf6ggfppyg2z-llvm-5.0.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/z86l2z7c9vl9zbwwvfvi9y7xcn551mbg-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/739cixlgxbg2bw134flqd0xmxmass1bc-clang-wrapper-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yx01b302az3dxrc671asm0ncvaxz0cc7-stdenv-darwin.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/76a7alwr1xrzi7idh0p5xsjxacl45wry-perl-5.24.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kyxdm1a7b1icvw3d4y94215cf7w5fb78-openssl-1.0.2p.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k00wd1j1wn83pz46ir7mgsn11kkdd2sx-openssl-1.1.0i.drv': 2 dependencies couldn't be built
error: build of '/nix/store/k00wd1j1wn83pz46ir7mgsn11kkdd2sx-openssl-1.1.0i.drv', '/nix/store/kyxdm1a7b1icvw3d4y94215cf7w5fb78-openssl-1.0.2p.drv' failed
```
