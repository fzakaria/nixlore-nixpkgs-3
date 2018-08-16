From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.03] PostgreSQL 10.5, 9.6.10, 9.5.14, 9.4.19 & 9.3.24 updates
Date: Thu, 16 Aug 2018 21:28:35 +0000
Message-ID: <45147.c413690333@nixpkgs.nixlore.dev>
In-Reply-To: <45147@nixpkgs.nixlore.dev>
References: <45147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45147#issuecomment-413690333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45147&attempt_id=ef561f74-ff8b-4c06-9fed-46a4d377b56a)

Attempted: postgresql100, postgresql93, postgresql94, postgresql95, postgresql96

Partial log (click to expand)
```
make[2]: Leaving directory '/build/postgresql-10.5/contrib/adminpack'
make -C xml2 all
make[2]: Entering directory '/build/postgresql-10.5/contrib/xml2'
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-format-truncation -O2 -fPIC -I. -I. -I../../src/include  -D_GNU_SOURCE -I/nix/store/jja6lbqjbdjpmv40r4k2kx3c1lvg37yv-libxml2-2.9.7-dev/include/libxml2   -c -o xpath.o xpath.c
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-format-truncation -O2 -I../../../src/include -D_GNU_SOURCE -I/nix/store/jja6lbqjbdjpmv40r4k2kx3c1lvg37yv-libxml2-2.9.7-dev/include/libxml2   -c -o print.o print.c
building of '/nix/store/6ckjccpymrg5sh6v8kpqahj07kl8r537-postgresql-10.5.drv' timed out after 3600 seconds
building of '/nix/store/gx0cyx7fryq69hkdzizbw91lpiyafcmk-postgresql-9.3.24.drv' timed out after 3600 seconds
building of '/nix/store/461547x9a78yhijgcjr25dr2fw1816sd-postgresql-9.5.14.drv' timed out after 3600 seconds
building of '/nix/store/jrfyybfkd6gfmjw97b2zwl6a0lllyp9w-postgresql-9.6.10.drv' timed out after 3600 seconds
error: build of '/nix/store/461547x9a78yhijgcjr25dr2fw1816sd-postgresql-9.5.14.drv', '/nix/store/6ckjccpymrg5sh6v8kpqahj07kl8r537-postgresql-10.5.drv', '/nix/store/gx0cyx7fryq69hkdzizbw91lpiyafcmk-postgresql-9.3.24.drv', '/nix/store/jrfyybfkd6gfmjw97b2zwl6a0lllyp9w-postgresql-9.6.10.drv' failed
```
