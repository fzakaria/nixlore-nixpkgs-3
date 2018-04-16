From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: package binary tools
Date: Mon, 16 Apr 2018 12:32:34 +0000
Message-ID: <38998.c381583174@nixpkgs.nixlore.dev>
In-Reply-To: <38998@nixpkgs.nixlore.dev>
References: <38998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38998#issuecomment-381583174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38998&attempt_id=8062210f-94cd-4812-8ae3-5de89d9ad519)

Attempted: rocksdb

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/jmyv4gj7dc1z87wx6jyc7gm7gxd22qrh-rocksdb-5.10.3/lib
patching script interpreter paths in /nix/store/jmyv4gj7dc1z87wx6jyc7gm7gxd22qrh-rocksdb-5.10.3
/nix/store/jmyv4gj7dc1z87wx6jyc7gm7gxd22qrh-rocksdb-5.10.3/lib/librocksdb.5.10.3.dylib: fixing dylib
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/703jj81g66akx3agqdgiav8aflnwrwsj-rocksdb-5.10.3-static/lib
patching script interpreter paths in /nix/store/703jj81g66akx3agqdgiav8aflnwrwsj-rocksdb-5.10.3-static
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5gxaimn6jn4liz96a2pmvcidgpmaz1aq-rocksdb-5.10.3-bin/bin
patching script interpreter paths in /nix/store/5gxaimn6jn4liz96a2pmvcidgpmaz1aq-rocksdb-5.10.3-bin
/nix/store/a4ayqyya4frdxwfs8qn3z4pg13yn7vb3-rocksdb-5.10.3-dev
```
