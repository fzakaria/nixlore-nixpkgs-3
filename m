From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Mon, 23 Apr 2018 15:53:36 +0000
Message-ID: <26508.c383625912@nixpkgs.nixlore.dev>
In-Reply-To: <26508@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#issuecomment-383625912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26508&attempt_id=7fe6cc0f-9c1c-4668-9ec8-7b1d1e47742b)

Attempted: altcoins.peercoin

Partial log (click to expand)
```
                 from ./db/filename.h:14,
                 from db/builder.cc:7:
./port/atomic_pointer.h:212:2: error: #error Please implement AtomicPointer for this platform.
 #error Please implement AtomicPointer for this platform.
  ^~~~~
make[1]: *** [Makefile:206: db/builder.o] Error 1
make[1]: Leaving directory '/build/source/src/leveldb'
make: *** [Makefile:426: /build/source/src/leveldb/libleveldb.a] Error 2
builder for '/nix/store/wp7nsi3gvk7n674sw3b7mfvm37vdjj3a-peercoin-0.6.2ppc.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/wp7nsi3gvk7n674sw3b7mfvm37vdjj3a-peercoin-0.6.2ppc.drv' failed
```
