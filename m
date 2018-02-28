From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.10.2 -> 5.10.3
Date: Wed, 28 Feb 2018 04:11:14 +0000
Message-ID: <35999.c369115645@nixpkgs.nixlore.dev>
In-Reply-To: <35999@nixpkgs.nixlore.dev>
References: <35999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35999#issuecomment-369115645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35999&attempt_id=11b6adf3-421b-4820-a09c-e053429c0798)

Partial log (click to expand)
```
WITH_JEMALLOC_FLAG=1
LUA_PATH=
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4db33wajzz0lsdms0bnpqizl280l3kwc-rocksdb-5.10.3
shrinking /nix/store/4db33wajzz0lsdms0bnpqizl280l3kwc-rocksdb-5.10.3/lib/librocksdb.so.5.10.3
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4db33wajzz0lsdms0bnpqizl280l3kwc-rocksdb-5.10.3/lib 
patching script interpreter paths in /nix/store/4db33wajzz0lsdms0bnpqizl280l3kwc-rocksdb-5.10.3
checking for references to /tmp/nix-build-rocksdb-5.10.3.drv-0 in /nix/store/4db33wajzz0lsdms0bnpqizl280l3kwc-rocksdb-5.10.3...
/nix/store/4db33wajzz0lsdms0bnpqizl280l3kwc-rocksdb-5.10.3
```
