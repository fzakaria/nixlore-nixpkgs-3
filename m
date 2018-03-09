From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Fri, 09 Mar 2018 23:57:11 +0000
Message-ID: <34444.c371979043@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-371979043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34444&attempt_id=f3278e2b-3955-45c2-8e52-1df4f84d176b)

Partial log (click to expand)
```
make: *** [Makefile:1835: db/transaction_log_impl.o] Error 1
make: *** [Makefile:1835: db/builder.o] Error 1
make: *** [Makefile:1835: db/managed_iterator.o] Error 1
make: *** [Makefile:1835: db/internal_stats.o] Error 1
make: *** [Makefile:1835: db/db_impl_experimental.o] Error 1
make: *** [Makefile:1835: db/column_family.o] Error 1
make: *** [Makefile:1835: db/version_set.o] Error 1
builder for '/nix/store/68kj37l301pdx9v93c9mlw4bb01g6zyb-rocksdb-5.10.3.drv' failed with exit code 2
cannot build derivation '/nix/store/bihrjm6z62cn009hh3gn7c0z2x72svnn-ceph-12.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bihrjm6z62cn009hh3gn7c0z2x72svnn-ceph-12.2.2.drv' failed
```
