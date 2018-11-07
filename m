From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Wed, 07 Nov 2018 19:41:39 +0000
Message-ID: <49776.c436752032@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-436752032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=7ad9a041-fc72-4e7e-80f3-f0d07a423924)

Attempted: liblapack, shogun

Partial log (click to expand)
```
-- Installing: /nix/store/d4qsxly2syvlji6likwl53yxb1b6j5bw-liblapack-3.8.0/lib/cmake/lapack-3.8.0/lapack-config-version.cmake
-- Installing: /nix/store/d4qsxly2syvlji6likwl53yxb1b6j5bw-liblapack-3.8.0/lib/pkgconfig/blas.pc
-- Installing: /nix/store/d4qsxly2syvlji6likwl53yxb1b6j5bw-liblapack-3.8.0/lib/libblas.a
-- Installing: /nix/store/d4qsxly2syvlji6likwl53yxb1b6j5bw-liblapack-3.8.0/lib/liblapack.a
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d4qsxly2syvlji6likwl53yxb1b6j5bw-liblapack-3.8.0/lib
patching script interpreter paths in /nix/store/d4qsxly2syvlji6likwl53yxb1b6j5bw-liblapack-3.8.0
cannot build derivation '/nix/store/bmabvfgglparcmcjcr6ygyl2wvs6843b-shogun-6.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bmabvfgglparcmcjcr6ygyl2wvs6843b-shogun-6.0.0.drv' failed
```
