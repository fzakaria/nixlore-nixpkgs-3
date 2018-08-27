From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Mon, 27 Aug 2018 18:12:39 +0000
Message-ID: <45432.c416317179@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416317179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=23d972a6-741c-4523-9897-c6815899d4cc)

Attempted: texlive.bin.core-big

Partial log (click to expand)
```
#include "lua.h"
         ^~~~~~~
1 error generated.
make[2]: *** [Makefile:7258: luatexdir/luasocket/src/liblua53socket_a-auxiliar.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-texlive-core-big.bin-2018.drv-0/texlive-20180414-source/WorkDir/texk/web2c'
make[1]: *** [Makefile:16136: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-texlive-core-big.bin-2018.drv-0/texlive-20180414-source/WorkDir/texk/web2c'
make: *** [Makefile:4121: all] Error 2
builder for '/nix/store/6cwzpwy5hswqbny1dnqi4ka220bm0294-texlive-core-big.bin-2018.drv' failed with exit code 2
error: build of '/nix/store/6cwzpwy5hswqbny1dnqi4ka220bm0294-texlive-core-big.bin-2018.drv' failed
```
