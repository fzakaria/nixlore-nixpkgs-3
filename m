From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.16 -> 1.37.34
Date: Wed, 14 Mar 2018 20:56:45 +0000
Message-ID: <35636.c373171947@nixpkgs.nixlore.dev>
In-Reply-To: <35636@nixpkgs.nixlore.dev>
References: <35636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35636#issuecomment-373171947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35636&attempt_id=9d7e1581-b62d-4f6e-afa3-f7a6127420c9)

Attempted: emscriptenPackages.zlib

Partial log (click to expand)
```
setting SOURCE_DATE_EPOCH to timestamp 1484501380 of file zlib-1.2.11/zutil.c
patching sources
configuring
INFO:root:generating system asset: is_vanilla.txt... (this will be cached in "/private/tmp/nix-build-emscripten-zlib-1.2.11.drv-0/.emscripten_cache/is_vanilla.txt" for subsequent builds)
INFO:root: - ok
Compiler error reporting is too harsh for ./configure (perhaps remove -Werror).
** ./configure aborting.
ERROR:root:Configure step failed with non-zero return code 1! Command line: ['./configure', '--prefix=/nix/store/xvv659ix482wjz6jm4ff91dg2mm76lmj-emscripten-zlib-1.2.11'] at /private/tmp/nix-build-emscripten-zlib-1.2.11.drv-0/zlib-1.2.11
builder for '/nix/store/g7dmgqidgs837nz65d0yb76p0an71f0m-emscripten-zlib-1.2.11.drv' failed with exit code 1
error: build of '/nix/store/g7dmgqidgs837nz65d0yb76p0an71f0m-emscripten-zlib-1.2.11.drv' failed
```
