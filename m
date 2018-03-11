From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: use split outputs
Date: Sun, 11 Mar 2018 15:50:29 +0000
Message-ID: <36809.c372125388@nixpkgs.nixlore.dev>
In-Reply-To: <36809@nixpkgs.nixlore.dev>
References: <36809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36809#issuecomment-372125388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36809&attempt_id=bda07efb-f91b-418c-8bbc-8fad6b61897d)

Attempted: rocksdb

Partial log (click to expand)
```
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/lvrd0gd2n01lnmamf2xax382jxlxf6bp-rocksdb-5.10.3-dev
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lvk2qav122p9gvyi0n8vi7krknlq9czf-rocksdb-5.10.3/lib
patching script interpreter paths in /nix/store/lvk2qav122p9gvyi0n8vi7krknlq9czf-rocksdb-5.10.3
/nix/store/lvk2qav122p9gvyi0n8vi7krknlq9czf-rocksdb-5.10.3/lib/librocksdb.5.10.3.dylib: fixing dylib
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iafqdb93znrxarna56760k5x0rihb048-rocksdb-5.10.3-static/lib
patching script interpreter paths in /nix/store/iafqdb93znrxarna56760k5x0rihb048-rocksdb-5.10.3-static
/nix/store/lvrd0gd2n01lnmamf2xax382jxlxf6bp-rocksdb-5.10.3-dev
```
