From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_gegl=5F0=5F3:_0.3.26_=E2=86=92_0.3.28?=
Date: Tue, 30 Jan 2018 19:13:18 +0000
Message-ID: <34428.r92684937@nixpkgs.nixlore.dev>
In-Reply-To: <34428@nixpkgs.nixlore.dev>
References: <34428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34428#pullrequestreview-92684937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34428)

Partial log (click to expand)
```
make[4]: Leaving directory '/private/tmp/nix-build-gegl-0.3.28.drv-0/gegl-0.3.28/tests/buffer'
make[3]: *** [Makefile:826: check-recursive] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-gegl-0.3.28.drv-0/gegl-0.3.28/tests/buffer'
make[2]: *** [Makefile:1129: check] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-gegl-0.3.28.drv-0/gegl-0.3.28/tests/buffer'
make[1]: *** [Makefile:513: check-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gegl-0.3.28.drv-0/gegl-0.3.28/tests'
make: *** [Makefile:633: check-recursive] Error 1
builder for '/nix/store/x7qdglmk6swv5ap05xf0gg7ww6gfhv22-gegl-0.3.28.drv' failed with exit code 2
error: build of '/nix/store/x7qdglmk6swv5ap05xf0gg7ww6gfhv22-gegl-0.3.28.drv' failed
```
