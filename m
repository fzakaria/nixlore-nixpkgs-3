From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb: use jemalloc 4.5.0
Date: Mon, 16 Apr 2018 12:47:00 +0000
Message-ID: <38995.c381587015@nixpkgs.nixlore.dev>
In-Reply-To: <38995@nixpkgs.nixlore.dev>
References: <38995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38995#issuecomment-381587015
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yorickvP Could it be that https://patch-diff.githubusercontent.com/raw/jemalloc/jemalloc/pull/1035.patch doesn't apply on top of jemalloc 4.5.0?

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
```
