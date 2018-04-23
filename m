From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: Use boehmgc
Date: Mon, 23 Apr 2018 22:56:55 +0000
Message-ID: <39391.c383748631@nixpkgs.nixlore.dev>
In-Reply-To: <39391@nixpkgs.nixlore.dev>
References: <39391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39391#issuecomment-383748631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39391&attempt_id=1f7ce12c-bf98-426b-aaf9-78c32245c5a9)

Attempted: maxima-ecl

Partial log (click to expand)
```
============================================================================
make[3]: *** [Makefile:558: test-suite.log] Error 1
make[3]: Leaving directory '/build/maxima-5.41.0/tests'
make[2]: *** [Makefile:666: check-TESTS] Error 2
make[2]: Leaving directory '/build/maxima-5.41.0/tests'
make[1]: *** [Makefile:792: check-am] Error 2
make[1]: Leaving directory '/build/maxima-5.41.0/tests'
make: *** [Makefile:457: check-recursive] Error 1
builder for '/nix/store/6d0rkj9myrdd2q4fh21v41rg6l9nvwjc-maxima-5.41.0.drv' failed with exit code 2
error: build of '/nix/store/6d0rkj9myrdd2q4fh21v41rg6l9nvwjc-maxima-5.41.0.drv' failed
```
