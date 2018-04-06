From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 1.2.15.3 -> 3.2
Date: Fri, 06 Apr 2018 21:29:20 +0000
Message-ID: <38529.c379386915@nixpkgs.nixlore.dev>
In-Reply-To: <38529@nixpkgs.nixlore.dev>
References: <38529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38529#issuecomment-379386915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38529&attempt_id=7f563dfc-75cc-4a92-8048-e54d96087dfe)

Attempted: hamlib

Partial log (click to expand)
```
      _SWIG_Tcl_ConvertPtr in hamlibtcl_wrap.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:678: hamlibtcl.la] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-hamlib-3.2.drv-0/hamlib-3.2/bindings'
make[1]: *** [Makefile:531: all] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-hamlib-3.2.drv-0/hamlib-3.2/bindings'
make: *** [Makefile:592: all-recursive] Error 1
builder for '/nix/store/2fapprmv829w5g3iwqzs8k54j66dwwfm-hamlib-3.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/2fapprmv829w5g3iwqzs8k54j66dwwfm-hamlib-3.2.drv' failed
```
