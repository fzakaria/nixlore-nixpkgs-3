From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_3: 5.3.4 -> 5.3.5
Date: Mon, 16 Jul 2018 21:29:44 +0000
Message-ID: <43643.c405388044@nixpkgs.nixlore.dev>
In-Reply-To: <43643@nixpkgs.nixlore.dev>
References: <43643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43643#issuecomment-405388044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43643&attempt_id=abfcbe3a-16ac-4f82-81f8-fece4fb7a3c0)

Attempted: lua5_3

Partial log (click to expand)
```
cd src && cp -d liblua.5.3.5.dylib /nix/store/i1spdy2yvhz4vhn0xxi7k313h2ccjahc-lua-5.3.5/lib
cd doc && cp -d lua.1 luac.1 /nix/store/i1spdy2yvhz4vhn0xxi7k313h2ccjahc-lua-5.3.5/share/man/man1
ln -s -f liblua.5.3.5.dylib /nix/store/i1spdy2yvhz4vhn0xxi7k313h2ccjahc-lua-5.3.5/lib/liblua.5.3.dylib
ln -s -f liblua.5.3.dylib /nix/store/i1spdy2yvhz4vhn0xxi7k313h2ccjahc-lua-5.3.5/lib/liblua.dylib
post-installation fixup
gzipping man pages under /nix/store/i1spdy2yvhz4vhn0xxi7k313h2ccjahc-lua-5.3.5/share/man/
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1spdy2yvhz4vhn0xxi7k313h2ccjahc-lua-5.3.5/lib  /nix/store/i1spdy2yvhz4vhn0xxi7k313h2ccjahc-lua-5.3.5/bin
patching script interpreter paths in /nix/store/i1spdy2yvhz4vhn0xxi7k313h2ccjahc-lua-5.3.5
/nix/store/i1spdy2yvhz4vhn0xxi7k313h2ccjahc-lua-5.3.5
```
