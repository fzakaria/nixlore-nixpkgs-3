From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mint-lang: Init at 2018.05.27
Date: Sat, 02 Jun 2018 00:55:10 +0000
Message-ID: <41148.c394044226@nixpkgs.nixlore.dev>
In-Reply-To: <41148@nixpkgs.nixlore.dev>
References: <41148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41148#issuecomment-394044226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41148&attempt_id=83abb710-d6c2-4ee2-812a-7ee9daeb5dae)

Attempted: mint

Partial log (click to expand)
```
gcc "${@}" -o '/nix/store/gy4xhqcpa3rpxgkv3yp5863z3kk7gqbi-mint-2018-05-27/bin/mint'  -rdynamic  `command -v pkg-config > /dev/null && pkg-config --libs libssl || printf %s '-lssl -lcrypto'` `command -v pkg-config > /dev/null && pkg-config --libs libcrypto || printf %s '-lcrypto'` -L/build/source/tmp/lib/duktape/src/.build/lib -L/build/source/tmp/lib/duktape/src/.build/include -lduktape -lm -lz -lpcre -lm -lgc -lpthread /nix/store/037w3gydb9y2w3x9969fwy1dg1anyirm-crystal-0.24.2/lib/crystal/ext/libcrystal.a -levent -lrt -ldl -L/usr/lib -L/usr/local/lib _main.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gy4xhqcpa3rpxgkv3yp5863z3kk7gqbi-mint-2018-05-27
shrinking /nix/store/gy4xhqcpa3rpxgkv3yp5863z3kk7gqbi-mint-2018-05-27/bin/mint
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gy4xhqcpa3rpxgkv3yp5863z3kk7gqbi-mint-2018-05-27/bin
patching script interpreter paths in /nix/store/gy4xhqcpa3rpxgkv3yp5863z3kk7gqbi-mint-2018-05-27
checking for references to /build in /nix/store/gy4xhqcpa3rpxgkv3yp5863z3kk7gqbi-mint-2018-05-27...
/nix/store/gy4xhqcpa3rpxgkv3yp5863z3kk7gqbi-mint-2018-05-27
```
