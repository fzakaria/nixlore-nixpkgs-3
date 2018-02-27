From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 1.2.15.3 -> 3.1
Date: Tue, 27 Feb 2018 02:38:32 +0000
Message-ID: <35697.c368726890@nixpkgs.nixlore.dev>
In-Reply-To: <35697@nixpkgs.nixlore.dev>
References: <35697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35697#issuecomment-368726890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35697&attempt_id=9dd645a8-31bc-4df5-9c3e-c015b98cda56)

Partial log (click to expand)
```
      _SwigPyObject_richcompare in hamlibpy_wrap.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:655: _Hamlib.la] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-hamlib-3.1.drv-0/hamlib-3.1/bindings'
make[1]: *** [Makefile:509: all] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-hamlib-3.1.drv-0/hamlib-3.1/bindings'
make: *** [Makefile:567: all-recursive] Error 1
builder for '/nix/store/qid5ikdgvwbs82ksaisfwlw7lbi3kap1-hamlib-3.1.drv' failed with exit code 2
error: build of '/nix/store/qid5ikdgvwbs82ksaisfwlw7lbi3kap1-hamlib-3.1.drv' failed
```
