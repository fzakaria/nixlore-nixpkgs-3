From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lambdaTerm: 1.12.0 -> 1.13
Date: Tue, 31 Jul 2018 21:20:03 +0000
Message-ID: <44271.c409371610@nixpkgs.nixlore.dev>
In-Reply-To: <44271@nixpkgs.nixlore.dev>
References: <44271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44271#issuecomment-409371610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44271&attempt_id=195b8516-2f1b-4bbf-82e4-b648297b63a3)

Attempted: ocamlPackages.lambdaTerm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6wm5rn45l0kzqi1m98xqzfa9n1g95s2d-ocaml4.06.1-lambda-term-1.13
shrinking /nix/store/6wm5rn45l0kzqi1m98xqzfa9n1g95s2d-ocaml4.06.1-lambda-term-1.13/bin/lambda-term-actions
shrinking /nix/store/6wm5rn45l0kzqi1m98xqzfa9n1g95s2d-ocaml4.06.1-lambda-term-1.13/lib/ocaml/4.06.1/site-lib/stublibs/dlllambda_term_stubs.so
shrinking /nix/store/6wm5rn45l0kzqi1m98xqzfa9n1g95s2d-ocaml4.06.1-lambda-term-1.13/lib/ocaml/4.06.1/site-lib/lambda-term/lambda_term.cmxs
gzipping man pages under /nix/store/6wm5rn45l0kzqi1m98xqzfa9n1g95s2d-ocaml4.06.1-lambda-term-1.13/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6wm5rn45l0kzqi1m98xqzfa9n1g95s2d-ocaml4.06.1-lambda-term-1.13/lib  /nix/store/6wm5rn45l0kzqi1m98xqzfa9n1g95s2d-ocaml4.06.1-lambda-term-1.13/bin
patching script interpreter paths in /nix/store/6wm5rn45l0kzqi1m98xqzfa9n1g95s2d-ocaml4.06.1-lambda-term-1.13
checking for references to /build in /nix/store/6wm5rn45l0kzqi1m98xqzfa9n1g95s2d-ocaml4.06.1-lambda-term-1.13...
/nix/store/6wm5rn45l0kzqi1m98xqzfa9n1g95s2d-ocaml4.06.1-lambda-term-1.13
```
