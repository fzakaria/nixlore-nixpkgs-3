From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.10.2 -> 5.10.3
Date: Wed, 28 Feb 2018 03:55:49 +0000
Message-ID: <35999.c369113530@nixpkgs.nixlore.dev>
In-Reply-To: <35999@nixpkgs.nixlore.dev>
References: <35999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35999#issuecomment-369113530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35999&attempt_id=97ff7aa9-b511-4a86-8557-7e5fbea1ad34)

Partial log (click to expand)
```
PROFILING_FLAGS=-pg
JEMALLOC=1
WITH_JEMALLOC_FLAG=1
LUA_PATH=
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7gwrv72wsk2yk1n40lhvpwx73gcql1js-rocksdb-5.10.3/lib
patching script interpreter paths in /nix/store/7gwrv72wsk2yk1n40lhvpwx73gcql1js-rocksdb-5.10.3
/nix/store/7gwrv72wsk2yk1n40lhvpwx73gcql1js-rocksdb-5.10.3/lib/librocksdb.5.10.3.dylib: fixing dylib
/nix/store/7gwrv72wsk2yk1n40lhvpwx73gcql1js-rocksdb-5.10.3
```
