From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint: 0.2.0 -> 0.2.1
Date: Mon, 27 Aug 2018 21:30:49 +0000
Message-ID: <45684.c416375507@nixpkgs.nixlore.dev>
In-Reply-To: <45684@nixpkgs.nixlore.dev>
References: <45684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45684#issuecomment-416375507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45684&attempt_id=dc229e00-7e67-4381-bca3-84efc895fa34)

Attempted: mint

Partial log (click to expand)
```
gcc "${@}" -o '/nix/store/7glaxw7jywwdf69airv3v4d3sgb01sa1-mint-0.2.1/bin/mint'  -rdynamic  `command -v pkg-config > /dev/null && pkg-config --libs --silence-errors libssl || printf %s '-lssl -lcrypto'` `command -v pkg-config > /dev/null && pkg-config --libs --silence-errors libcrypto || printf %s '-lcrypto'` -L/build/source/tmp/lib/duktape/src/.build/lib -L/build/source/tmp/lib/duktape/src/.build/include -lduktape -lm -lz -lpcre -lm -lgc -lpthread /nix/store/r7i13584f87hb93s3ndd595fygrs9z2z-crystal-0.26.0/lib/crystal/ext/libcrystal.a -levent -lrt -ldl -L/usr/lib -L/usr/local/lib _main.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7glaxw7jywwdf69airv3v4d3sgb01sa1-mint-0.2.1
shrinking /nix/store/7glaxw7jywwdf69airv3v4d3sgb01sa1-mint-0.2.1/bin/mint
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7glaxw7jywwdf69airv3v4d3sgb01sa1-mint-0.2.1/bin
patching script interpreter paths in /nix/store/7glaxw7jywwdf69airv3v4d3sgb01sa1-mint-0.2.1
checking for references to /build in /nix/store/7glaxw7jywwdf69airv3v4d3sgb01sa1-mint-0.2.1...
/nix/store/7glaxw7jywwdf69airv3v4d3sgb01sa1-mint-0.2.1
```
