From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.lmdb: 0.92 -> 0.94
Date: Wed, 24 Oct 2018 10:08:26 +0000
Message-ID: <48985.c432596872@nixpkgs.nixlore.dev>
In-Reply-To: <48985@nixpkgs.nixlore.dev>
References: <48985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48985#issuecomment-432596872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48985&attempt_id=0b1c17e0-5558-4183-b04a-00c2f99c8c71)

Attempted: python36Packages.lmdb

Partial log (click to expand)
```
/private/tmp/nix-build-python3.6-lmdb-0.94.drv-0/lmdb-0.94/dist /private/tmp/nix-build-python3.6-lmdb-0.94.drv-0/lmdb-0.94
Processing ./lmdb-0.94-cp36-cp36m-macosx_10_6_x86_64.whl
Installing collected packages: lmdb
Successfully installed lmdb-0.94
/private/tmp/nix-build-python3.6-lmdb-0.94.drv-0/lmdb-0.94
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8bj855n14dkdd034s0x29g1pyf6cn0hg-python3.6-lmdb-0.94/lib
patching script interpreter paths in /nix/store/8bj855n14dkdd034s0x29g1pyf6cn0hg-python3.6-lmdb-0.94
/nix/store/8bj855n14dkdd034s0x29g1pyf6cn0hg-python3.6-lmdb-0.94
```
