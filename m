From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mint: 0.0.4 -> 0.1.0
Date: Fri, 06 Jul 2018 09:29:09 +0000
Message-ID: <43103.c402981373@nixpkgs.nixlore.dev>
In-Reply-To: <43103@nixpkgs.nixlore.dev>
References: <43103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43103#issuecomment-402981373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43103&attempt_id=e253ca06-9e71-4748-8cae-39707d477298)

Attempted: mint

Partial log (click to expand)
```
gcc "${@}" -o '/nix/store/a0pwwf736mkpkf33r42g9i28305zn3ik-mint-0.1.0/bin/mint'  -rdynamic  `command -v pkg-config > /dev/null && pkg-config --libs --silence-errors libssl || printf %s '-lssl -lcrypto'` `command -v pkg-config > /dev/null && pkg-config --libs --silence-errors libcrypto || printf %s '-lcrypto'` -L/build/source/tmp/lib/duktape/src/.build/lib -L/build/source/tmp/lib/duktape/src/.build/include -lduktape -lm -lz -lpcre -lm -lgc -lpthread /nix/store/6p18brdpbj91snn4zmg9dwb4yyaf1501-crystal-0.25.0/lib/crystal/ext/libcrystal.a -levent -lrt -ldl -L/usr/lib -L/usr/local/lib _main.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a0pwwf736mkpkf33r42g9i28305zn3ik-mint-0.1.0
shrinking /nix/store/a0pwwf736mkpkf33r42g9i28305zn3ik-mint-0.1.0/bin/mint
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0pwwf736mkpkf33r42g9i28305zn3ik-mint-0.1.0/bin
patching script interpreter paths in /nix/store/a0pwwf736mkpkf33r42g9i28305zn3ik-mint-0.1.0
checking for references to /build in /nix/store/a0pwwf736mkpkf33r42g9i28305zn3ik-mint-0.1.0...
/nix/store/a0pwwf736mkpkf33r42g9i28305zn3ik-mint-0.1.0
```
