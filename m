From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2, rework debug-info-from-env
Date: Thu, 06 Sep 2018 23:26:18 +0000
Message-ID: <46229.c419273230@nixpkgs.nixlore.dev>
In-Reply-To: <46229@nixpkgs.nixlore.dev>
References: <46229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46229#issuecomment-419273230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46229&attempt_id=02a548c6-2253-4ba7-8bfc-94f00fc097a2)

Attempted: gdb

Partial log (click to expand)
```
extern void store_integer (gdb_byte *addr, int len, enum bfd_endian byte_order,
            ^
2 warnings and 1 error generated.
make[2]: *** [Makefile:1620: aarch64-linux-tdep.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-gdb-8.2.drv-0/gdb-8.2/gdb'
make[1]: *** [Makefile:8519: all-gdb] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-gdb-8.2.drv-0/gdb-8.2'
make: *** [Makefile:878: all] Error 2
builder for '/nix/store/q9vhyg9l19jjkps96p20rqszim60mbxx-gdb-8.2.drv' failed with exit code 2
error: build of '/nix/store/q9vhyg9l19jjkps96p20rqszim60mbxx-gdb-8.2.drv' failed
```
