From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb: use jemalloc 4.5.0
Date: Mon, 16 Apr 2018 12:40:28 +0000
Message-ID: <38995.c381585287@nixpkgs.nixlore.dev>
In-Reply-To: <38995@nixpkgs.nixlore.dev>
References: <38995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38995#issuecomment-381585287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38995&attempt_id=81b81b5e-5a76-47a5-97bd-608d26d6e98e)

Attempted: jemalloc450, jemalloc

The following builds were skipped because they don't evaluate on aarch64-linux: rocksdb

Partial log (click to expand)
```
unpacking source archive /nix/store/b9dfy92gxqfraspgqy6rg878gxsaix9c-jemalloc-4.5.0.tar.bz2
source root is jemalloc-4.5.0
setting SOURCE_DATE_EPOCH to timestamp 1488337890 of file jemalloc-4.5.0/doc/jemalloc.3
patching sources
applying patch /nix/store/b6f91c62msrmhq6y8pcpbvk1blx8y0gi-1035.patch
patching file include/jemalloc/internal/rtree.h
Hunk #1 FAILED at 178.
1 out of 1 hunk FAILED -- saving rejects to file include/jemalloc/internal/rtree.h.rej
builder for '/nix/store/87jsds5r4afi808p46sixi2c84j6593d-jemalloc-4.5.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/87jsds5r4afi808p46sixi2c84j6593d-jemalloc-4.5.0.drv' failed
```
