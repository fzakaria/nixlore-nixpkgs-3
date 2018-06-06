From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mint: 2018-05-27 -> 0.0.3
Date: Wed, 06 Jun 2018 20:03:12 +0000
Message-ID: <41554.c395195586@nixpkgs.nixlore.dev>
In-Reply-To: <41554@nixpkgs.nixlore.dev>
References: <41554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41554#issuecomment-395195586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41554&attempt_id=6c37f533-fcf5-4284-b4d2-2a623b8afd83)

Attempted: mint

Partial log (click to expand)
```
gcc "${@}" -o '/nix/store/3rjc364g41vzwic1r7jm6zi1h487lyp4-mint-0.0.3/bin/mint'  -rdynamic  `command -v pkg-config > /dev/null && pkg-config --libs libssl || printf %s '-lssl -lcrypto'` `command -v pkg-config > /dev/null && pkg-config --libs libcrypto || printf %s '-lcrypto'` -L/build/source/tmp/lib/duktape/src/.build/lib -L/build/source/tmp/lib/duktape/src/.build/include -lduktape -lm -lz -lpcre -lm -lgc -lpthread /nix/store/dbhbcd92a35gmq0bk15lhq2kjvwh0hcb-crystal-0.24.2/lib/crystal/ext/libcrystal.a -levent -lrt -ldl -L/usr/lib -L/usr/local/lib _main.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3rjc364g41vzwic1r7jm6zi1h487lyp4-mint-0.0.3
shrinking /nix/store/3rjc364g41vzwic1r7jm6zi1h487lyp4-mint-0.0.3/bin/mint
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3rjc364g41vzwic1r7jm6zi1h487lyp4-mint-0.0.3/bin
patching script interpreter paths in /nix/store/3rjc364g41vzwic1r7jm6zi1h487lyp4-mint-0.0.3
checking for references to /build in /nix/store/3rjc364g41vzwic1r7jm6zi1h487lyp4-mint-0.0.3...
/nix/store/3rjc364g41vzwic1r7jm6zi1h487lyp4-mint-0.0.3
```
