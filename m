From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.10.2 -> 5.10.3
Date: Wed, 28 Feb 2018 17:32:55 +0000
Message-ID: <35999.c369317579@nixpkgs.nixlore.dev>
In-Reply-To: <35999@nixpkgs.nixlore.dev>
References: <35999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35999#issuecomment-369317579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35999&attempt_id=3fe5b7b5-9180-4fbf-a479-c72700f0fae7)

Partial log (click to expand)
```
 ^
make: *** [Makefile:1835: db/write_batch.o] Error 1
make: *** [Makefile:1835: db/forward_iterator.o] Error 1
make: *** [Makefile:1835: db/flush_job.o] Error 1
make: *** [Makefile:1835: db/db_impl_write.o] Error 1
make: *** [Makefile:1835: db/compacted_db_impl.o] Error 1
make: *** [Makefile:1835: db/internal_stats.o] Error 1
make: *** [Makefile:1835: db/column_family.o] Error 1
builder for '/nix/store/68kj37l301pdx9v93c9mlw4bb01g6zyb-rocksdb-5.10.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/68kj37l301pdx9v93c9mlw4bb01g6zyb-rocksdb-5.10.3.drv' failed
```
