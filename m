From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: 4.1.1p1 -> 4.1.1p2
Date: Sat, 21 Jul 2018 05:34:51 +0000
Message-ID: <43853.c406772276@nixpkgs.nixlore.dev>
In-Reply-To: <43853@nixpkgs.nixlore.dev>
References: <43853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43853#issuecomment-406772276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43853&attempt_id=db808da4-2518-408a-964e-5cda4df349f2)

Attempted: pkgsi686Linux.singular

Partial log (click to expand)
```
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:1182: Singular] Error 1
make[3]: Leaving directory '/build/singular-4.1.1/Singular'
make[2]: *** [Makefile:2026: install-recursive] Error 1
make[2]: Leaving directory '/build/singular-4.1.1/Singular'
make[1]: *** [Makefile:2352: install] Error 2
make[1]: Leaving directory '/build/singular-4.1.1/Singular'
make: *** [Makefile:656: install-recursive] Error 1
builder for '/nix/store/a1k5rmrs30fhbl0l9a45jjjy1ca4g04r-singular-4.1.1p2.drv' failed with exit code 2
error: build of '/nix/store/a1k5rmrs30fhbl0l9a45jjjy1ca4g04r-singular-4.1.1p2.drv' failed
```
