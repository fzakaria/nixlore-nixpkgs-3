From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 04:39:17 +0000
Message-ID: <48602.c430487061@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430487061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=336f9a67-6499-4e5c-8c3f-435ba73d0acb)

Attempted: pkgs.pkgsCross.mingwW64.brotli

Partial log (click to expand)
```
x86_64-pc-mingw32-strip is /nix/store/ml5yia4y3ib60zrzpxqqfqmnr4xiwg45-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/v99ahqb79nya7aiz88l2kw1603zadww8-brotli-1.0.6-x86_64-pc-mingw32/bin
patching script interpreter paths in /nix/store/v99ahqb79nya7aiz88l2kw1603zadww8-brotli-1.0.6-x86_64-pc-mingw32
x86_64-pc-mingw32-strip is /nix/store/ml5yia4y3ib60zrzpxqqfqmnr4xiwg45-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/xr8q6j6p58jwny9i6agmr5bgk5vmn6fn-brotli-1.0.6-x86_64-pc-mingw32-dev/lib
patching script interpreter paths in /nix/store/xr8q6j6p58jwny9i6agmr5bgk5vmn6fn-brotli-1.0.6-x86_64-pc-mingw32-dev
x86_64-pc-mingw32-strip is /nix/store/ml5yia4y3ib60zrzpxqqfqmnr4xiwg45-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/452dzhmxvikf3m2fpc9ywway949d453a-brotli-1.0.6-x86_64-pc-mingw32-lib/lib
patching script interpreter paths in /nix/store/452dzhmxvikf3m2fpc9ywway949d453a-brotli-1.0.6-x86_64-pc-mingw32-lib
/nix/store/v99ahqb79nya7aiz88l2kw1603zadww8-brotli-1.0.6-x86_64-pc-mingw32
```
