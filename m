From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.memorycoin: use boost165
Date: Sat, 10 Mar 2018 10:15:19 +0000
Message-ID: <36740.c372018992@nixpkgs.nixlore.dev>
In-Reply-To: <36740@nixpkgs.nixlore.dev>
References: <36740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36740#issuecomment-372018992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36740&attempt_id=d8f6f86f-2e6d-43f7-8660-a5301d350eb2)

Partial log (click to expand)
```
                 from ./db/filename.h:14,
                 from db/builder.cc:7:
./port/atomic_pointer.h:212:2: error: #error Please implement AtomicPointer for this platform.
 #error Please implement AtomicPointer for this platform.
  ^~~~~
make[1]: *** [Makefile:202: db/builder.o] Error 1
make[1]: Leaving directory '/build/memorycoin-0.8.5/src/leveldb'
make: *** [Makefile:382: /build/memorycoin-0.8.5/src/leveldb/libleveldb.a] Error 2
builder for '/nix/store/rybn21c6bmxjglrl3z20xl04l7hc6mp6-memorycoin-0.8.5.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/rybn21c6bmxjglrl3z20xl04l7hc6mp6-memorycoin-0.8.5.drv' failed
```
