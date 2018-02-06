From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.1.2 to 5.10.2
Date: Tue, 06 Feb 2018 14:33:32 +0000
Message-ID: <34662.c363439899@nixpkgs.nixlore.dev>
In-Reply-To: <34662@nixpkgs.nixlore.dev>
References: <34662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34662#issuecomment-363439899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34662&attempt_id=296f4af2-7b04-4153-bd33-63781df0be12)

Partial log (click to expand)
```
PROFILING_FLAGS=-pg
JEMALLOC=1
WITH_JEMALLOC_FLAG=1
LUA_PATH=
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/73hz65zs8hlszjqm14bigl91p8cqf6ny-rocksdb-5.10.2/lib
patching script interpreter paths in /nix/store/73hz65zs8hlszjqm14bigl91p8cqf6ny-rocksdb-5.10.2
/nix/store/73hz65zs8hlszjqm14bigl91p8cqf6ny-rocksdb-5.10.2/lib/librocksdb.5.10.2.dylib: fixing dylib
/nix/store/73hz65zs8hlszjqm14bigl91p8cqf6ny-rocksdb-5.10.2
```
