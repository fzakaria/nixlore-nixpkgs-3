From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lambdaTerm: 1.12.0 -> 1.13
Date: Tue, 31 Jul 2018 21:20:06 +0000
Message-ID: <44271.c409371630@nixpkgs.nixlore.dev>
In-Reply-To: <44271@nixpkgs.nixlore.dev>
References: <44271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44271#issuecomment-409371630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44271&attempt_id=1462c960-15d1-4009-bc28-d6e543c34ca9)

Attempted: ocamlPackages.lambdaTerm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fnlpk82a7zrxzpbgk3vgg5cxzn0h25sl-ocaml4.05.0-lambda-term-1.13
shrinking /nix/store/fnlpk82a7zrxzpbgk3vgg5cxzn0h25sl-ocaml4.05.0-lambda-term-1.13/lib/ocaml/4.05.0/site-lib/stublibs/dlllambda_term_stubs.so
shrinking /nix/store/fnlpk82a7zrxzpbgk3vgg5cxzn0h25sl-ocaml4.05.0-lambda-term-1.13/lib/ocaml/4.05.0/site-lib/lambda-term/lambda_term.cmxs
shrinking /nix/store/fnlpk82a7zrxzpbgk3vgg5cxzn0h25sl-ocaml4.05.0-lambda-term-1.13/bin/lambda-term-actions
gzipping man pages under /nix/store/fnlpk82a7zrxzpbgk3vgg5cxzn0h25sl-ocaml4.05.0-lambda-term-1.13/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnlpk82a7zrxzpbgk3vgg5cxzn0h25sl-ocaml4.05.0-lambda-term-1.13/lib  /nix/store/fnlpk82a7zrxzpbgk3vgg5cxzn0h25sl-ocaml4.05.0-lambda-term-1.13/bin
patching script interpreter paths in /nix/store/fnlpk82a7zrxzpbgk3vgg5cxzn0h25sl-ocaml4.05.0-lambda-term-1.13
checking for references to /build in /nix/store/fnlpk82a7zrxzpbgk3vgg5cxzn0h25sl-ocaml4.05.0-lambda-term-1.13...
/nix/store/fnlpk82a7zrxzpbgk3vgg5cxzn0h25sl-ocaml4.05.0-lambda-term-1.13
```
