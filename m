From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 20:05:54 +0000
Message-ID: <48602.c430769398@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430769398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=0ec013d2-6a4a-48e6-8abd-d26850451461)

Attempted: pkgsCross.mingwW64.nix

Partial log (click to expand)
```
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/7g5g0gddj16jhhnn36ya1x39f45r85ql-curl-7.59.0-x86_64-pc-mingw32/lib
patching script interpreter paths in /nix/store/7g5g0gddj16jhhnn36ya1x39f45r85ql-curl-7.59.0-x86_64-pc-mingw32
gzipping man pages under /nix/store/h25xwv3nzz7j1nqc66k94nmmi05zin44-curl-7.59.0-x86_64-pc-mingw32-man/share/man/
x86_64-pc-mingw32-strip is /nix/store/ml5yia4y3ib60zrzpxqqfqmnr4xiwg45-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
patching script interpreter paths in /nix/store/h25xwv3nzz7j1nqc66k94nmmi05zin44-curl-7.59.0-x86_64-pc-mingw32-man
gzipping man pages under /nix/store/5x0zbxxf69w1ma4g3vir7f7zsamq7rxi-curl-7.59.0-x86_64-pc-mingw32-devdoc/share/man/
x86_64-pc-mingw32-strip is /nix/store/ml5yia4y3ib60zrzpxqqfqmnr4xiwg45-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
patching script interpreter paths in /nix/store/5x0zbxxf69w1ma4g3vir7f7zsamq7rxi-curl-7.59.0-x86_64-pc-mingw32-devdoc
cannot build derivation '/nix/store/1rzfrrdqfz7l9dywnik42p3y8p597miy-nix-2.1.3-x86_64-pc-mingw32.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1rzfrrdqfz7l9dywnik42p3y8p597miy-nix-2.1.3-x86_64-pc-mingw32.drv' failed
```
