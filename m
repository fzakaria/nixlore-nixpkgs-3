From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.6.0 -> 0.7.1
Date: Sat, 03 Feb 2018 10:13:16 +0000
Message-ID: <34550.c362795601@nixpkgs.nixlore.dev>
In-Reply-To: <34550@nixpkgs.nixlore.dev>
References: <34550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34550#issuecomment-362795601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34550&attempt_id=d8cf5083-6cb6-4468-be6a-01b7c4cfe88c)

Partial log (click to expand)
```
Compiling kitty/data-types.c ...
Compiling kitty/cursor.c ...
Compiling kitty/colors.c ...
Compiling kitty/child.c ...
Compiling kitty/child-monitor.c ...
Compiling kitty/charsets.c ...
Compiling kitty/parser_dump.c ...
gcc -MMD -Wextra -Wno-missing-field-initializers -Wall -std=c99 -D_XOPEN_SOURCE=700 -pedantic-errors -Werror -O3 -DNDEBUG -fwrapv -fstack-protector-strong -pipe -fvisibility=hidden -fPIC -flto -pthread -DPRIMARY_VERSION=4000 -DSECONDARY_VERSION=7 -I/nix/store/f7j8af7gdwsy0gg8xchkw77n97d2pxn4-zlib-1.2.11-dev/include -I/nix/store/28hv0yafp3xix0pisj5iix0lm1fmr0i4-libpng-apng-1.6.34-dev/include/libpng16 -I/nix/store/7r5ny3pz1xhkrhnrbd040i1gqkqgkxpk-fontconfig-2.12.1-dev/include -I/nix/store/7kfdq337p0hpjpjkp5pq96b7dm3mh172-expat-2.2.5-dev/include -I/nix/store/83a5ziz460cawi55hx846h7m84qc7bms-freetype-2.7.1-dev/include/freetype2 -I/nix/store/7xw1798p6xh2bankf7x1imxznf47dncm-harfbuzz-1.7.1-dev/include/harfbuzz -I/nix/store/4yfkb61l14x37pkqdmg4ck61xh5wg49z-python3-3.6.4/include/python3.6m -I/nix/store/4yfkb61l14x37pkqdmg4ck61xh5wg49z-python3-3.6.4/include/python3.6m -c /build/source/kitty/screen.c -o /build/source/build/fast_data_types-screen.c.o
builder for '/nix/store/zvvybmfaim3lkbv2lmv7vafsg969fpbb-kitty-0.7.1.drv' failed with exit code 1
error: build of '/nix/store/zvvybmfaim3lkbv2lmv7vafsg969fpbb-kitty-0.7.1.drv' failed
```
