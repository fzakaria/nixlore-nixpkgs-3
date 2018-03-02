From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librdmacm: 1.0.21 -> 1.1.0
Date: Fri, 02 Mar 2018 03:44:56 +0000
Message-ID: <35797.c369811493@nixpkgs.nixlore.dev>
In-Reply-To: <35797@nixpkgs.nixlore.dev>
References: <35797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35797#issuecomment-369811493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35797&attempt_id=1a1a4866-1b62-401b-9ca0-db93a9002c0f)

Partial log (click to expand)
```
./util/coding.h:114:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
make: *** [Makefile:1835: db/db_impl_readonly.o] Error 1
make: *** [Makefile:1835: db/db_iter.o] Error 1
make: *** [Makefile:1835: db/db_impl_open.o] Error 1
builder for '/nix/store/68kj37l301pdx9v93c9mlw4bb01g6zyb-rocksdb-5.10.3.drv' failed with exit code 2
cannot build derivation '/nix/store/85rsqhy6giq6zwx238466vdbzfqs3j9r-ceph-12.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/krkfayk08xgf9w8bsbb4hcaarhg99n5g-samba-4.7.4.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/krkfayk08xgf9w8bsbb4hcaarhg99n5g-samba-4.7.4.drv', '/nix/store/w7ih22qpaxr6nn9lq3jdcw0cymlcsn5q-librdmacm-1.1.0.drv' failed
```
