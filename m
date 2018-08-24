From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 3.2 -> 3.3
Date: Fri, 24 Aug 2018 11:44:56 +0000
Message-ID: <45577.c415735137@nixpkgs.nixlore.dev>
In-Reply-To: <45577@nixpkgs.nixlore.dev>
References: <45577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45577#issuecomment-415735137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45577&attempt_id=bd685299-06af-4cb0-997a-712c61bece9c)

Attempted: hamlib

Partial log (click to expand)
```
      _SWIG_Tcl_ConvertPtr in hamlibtcl_wrap.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:678: hamlibtcl.la] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-hamlib-3.3.drv-0/hamlib-3.3/bindings'
make[1]: *** [Makefile:531: all] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-hamlib-3.3.drv-0/hamlib-3.3/bindings'
make: *** [Makefile:592: all-recursive] Error 1
builder for '/nix/store/brillj9fhc248n3c674mv0g6dgwai4lp-hamlib-3.3.drv' failed with exit code 2
error: build of '/nix/store/brillj9fhc248n3c674mv0g6dgwai4lp-hamlib-3.3.drv' failed
```
