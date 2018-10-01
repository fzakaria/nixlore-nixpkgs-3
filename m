From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint: 0.2.1 -> 0.3.1
Date: Mon, 01 Oct 2018 15:31:20 +0000
Message-ID: <47586.c425951707@nixpkgs.nixlore.dev>
In-Reply-To: <47586@nixpkgs.nixlore.dev>
References: <47586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47586#issuecomment-425951707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47586&attempt_id=2ec156bd-df27-4363-843c-866a1b05e944)

Attempted: mint

Partial log (click to expand)
```
gcc "${@}" -o '/nix/store/faphrq0h8nyiz1vc6irsd8kjc3n8acdm-mint-0.3.1/bin/mint'  -rdynamic  -lyaml `command -v pkg-config > /dev/null && pkg-config --libs --silence-errors libssl || printf %s '-lssl -lcrypto'` `command -v pkg-config > /dev/null && pkg-config --libs --silence-errors libcrypto || printf %s '-lcrypto'` -L/build/source/tmp/lib/duktape/src/.build/lib -L/build/source/tmp/lib/duktape/src/.build/include -lduktape -lm -lz -lpcre -lm -lgc -lpthread /nix/store/sqbpy4v88whsjnwfsspsmwixvkdqynyg-crystal-0.26.0/lib/crystal/ext/libcrystal.a -levent -lrt -ldl -L/usr/lib -L/usr/local/lib _main.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/faphrq0h8nyiz1vc6irsd8kjc3n8acdm-mint-0.3.1
shrinking /nix/store/faphrq0h8nyiz1vc6irsd8kjc3n8acdm-mint-0.3.1/bin/mint
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/faphrq0h8nyiz1vc6irsd8kjc3n8acdm-mint-0.3.1/bin
patching script interpreter paths in /nix/store/faphrq0h8nyiz1vc6irsd8kjc3n8acdm-mint-0.3.1
checking for references to /build in /nix/store/faphrq0h8nyiz1vc6irsd8kjc3n8acdm-mint-0.3.1...
/nix/store/faphrq0h8nyiz1vc6irsd8kjc3n8acdm-mint-0.3.1
```
