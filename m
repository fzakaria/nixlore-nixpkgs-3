From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Wed, 07 Nov 2018 08:17:18 +0000
Message-ID: <49776.c436540736@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-436540736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=4bbca2f0-9f4a-4b60-9721-f15f5a09d5ff)

Attempted: petsc, shogun, openblas

The following builds were skipped because they don't evaluate on x86_64-darwin: openmodelica, giac

Partial log (click to expand)
```
make PETSC_DIR=/nix/store/mzlyphzrjqs1g6yjmi6dpbxblfi7spq2-petsc-3.8.4 PETSC_ARCH="" test
====================================
/nix/store/f5aw0jl41r3nydav2mprvd2zyb76hg92-gnumake-4.2.1/bin/make  --no-print-directory PETSC_ARCH=arch-darwin-c-debug PETSC_DIR=/private/tmp/nix-build-petsc-3.8.4.drv-0/petsc-3.8.4 mpi4py-install petsc4py-install
make[1]: Nothing to be done for 'mpi4py-install'.
make[1]: Nothing to be done for 'petsc4py-install'.
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzlyphzrjqs1g6yjmi6dpbxblfi7spq2-petsc-3.8.4/lib  /nix/store/mzlyphzrjqs1g6yjmi6dpbxblfi7spq2-petsc-3.8.4/bin
patching script interpreter paths in /nix/store/mzlyphzrjqs1g6yjmi6dpbxblfi7spq2-petsc-3.8.4
error: build of '/nix/store/ij8pl9nda6kfl48s1d4g8x2iw15nzv0b-shogun-6.0.0.drv' failed
```
