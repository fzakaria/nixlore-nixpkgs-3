From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] HEIF support
Date: Sun, 01 Jul 2018 16:59:13 +0000
Message-ID: <42841.c401619103@nixpkgs.nixlore.dev>
In-Reply-To: <42841@nixpkgs.nixlore.dev>
References: <42841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42841#issuecomment-401619103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42841&attempt_id=6eb8be9f-b59a-4f8c-b989-004935389a01)

Attempted: gimp, imagemagick, imagemagick7, krita, libde265, libheif

Partial log (click to expand)
```
make[4]: Leaving directory '/build/gimp-2.10.2/app/tests'
make[3]: *** [Makefile:1361: check-recursive] Error 1
make[3]: Leaving directory '/build/gimp-2.10.2/app/tests'
make[2]: *** [Makefile:1233: check-recursive] Error 1
make[2]: Leaving directory '/build/gimp-2.10.2/app'
make[1]: *** [Makefile:850: check-recursive] Error 1
make[1]: Leaving directory '/build/gimp-2.10.2'
make: *** [Makefile:1143: check] Error 2
builder for '/nix/store/xhv9l6jl1jyhy0zn0z6hq63vs8fpjgiq-gimp-2.10.2.drv' failed with exit code 2
error: build of '/nix/store/xhv9l6jl1jyhy0zn0z6hq63vs8fpjgiq-gimp-2.10.2.drv', '/nix/store/zz6kkydii54y3fd8zvkrs1940szhaqd6-krita-4.1.0.drv' failed
```
