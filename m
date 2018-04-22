From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: cleanup expression
Date: Sun, 22 Apr 2018 23:59:46 +0000
Message-ID: <39351.c383422388@nixpkgs.nixlore.dev>
In-Reply-To: <39351@nixpkgs.nixlore.dev>
References: <39351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39351#issuecomment-383422388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39351&attempt_id=c50e2366-34fb-4616-b7f7-8dcc5ac2b8d9)

Attempted: calc

Partial log (click to expand)
```
 E_FUNC size_t memsize(VALUE *vp);
        ^~~~~~
../value.h:526:47: error: unknown type name 'size_t'
 E_FUNC STRING *stringncpy(STRING *, STRING *, size_t);
                                               ^~~~~~
make[1]: *** [<builtin>: c_devnull.o] Error 1
make[1]: Leaving directory '/build/calc-2.12.6.6/custom'
make: *** [Makefile:3786: custom/.all] Error 2
builder for '/nix/store/hsldlcbrxn9frxy2aw5m025jpdy15pn3-calc-2.12.6.6.drv' failed with exit code 2
error: build of '/nix/store/hsldlcbrxn9frxy2aw5m025jpdy15pn3-calc-2.12.6.6.drv' failed
```
