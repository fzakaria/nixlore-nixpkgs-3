From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: cleanup expression
Date: Mon, 23 Apr 2018 00:00:08 +0000
Message-ID: <39351.c383422411@nixpkgs.nixlore.dev>
In-Reply-To: <39351@nixpkgs.nixlore.dev>
References: <39351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39351#issuecomment-383422411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39351&attempt_id=c4c8daef-7c95-41ff-9c43-c03491db3057)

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
builder for '/nix/store/3c83l4syxv83faqqdgn5bwdcgymsh9k6-calc-2.12.6.6.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/3c83l4syxv83faqqdgn5bwdcgymsh9k6-calc-2.12.6.6.drv' failed
```
