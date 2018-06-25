From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.re: 1.7.1 -> 1.7.3
Date: Mon, 25 Jun 2018 10:01:54 +0000
Message-ID: <42551.c399899288@nixpkgs.nixlore.dev>
In-Reply-To: <42551@nixpkgs.nixlore.dev>
References: <42551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42551#issuecomment-399899288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42551&attempt_id=1c3bd318-8e9a-4c68-b3c2-b92f0e201aca)

Attempted: ocamlPackages.re, ocamlPackages.bap, libbap

Partial log (click to expand)
```
findlib: [WARNING] Interface topdirs.cmi occurs in several directories: /nix/store/bgjl5hg5jgx2s5shw32gjkwg2z894z46-ocaml-4.06.1/lib/ocaml/compiler-libs, /nix/store/bgjl5hg5jgx2s5shw32gjkwg2z894z46-ocaml-4.06.1/lib/ocaml
File "src/lib/uTop.cppo.ml", line 152, characters 22-79:
Error: Some record fields are undefined: out_indent
Command exited with code 2.
E: Failure("Command ''/nix/store/b6qr4p56ls54dhd8d531vay6ci12d4xp-ocamlbuild-0.12.0/bin/ocamlbuild' src/lib/utop.cma src/lib/utop.cmxa src/lib/utop.a src/lib/utop.cmxs src/camlp4/utop-camlp4.cma src/camlp4/utop-camlp4.cmxa src/camlp4/utop-camlp4.a src/camlp4/utop-camlp4.cmxs src/top/uTop_top.byte src/top/uTop_top_full.byte -use-ocamlfind -plugin-tags 'package(cppo_ocamlbuild)' -tag debug' terminated with error code 10")
make: *** [Makefile:27: build] Error 1
builder for '/nix/store/ffivb6frlnyr94zwb8if9460si79id0k-utop-1.19.3.drv' failed with exit code 2
cannot build derivation '/nix/store/76mr6p2rv33v4gpa4vzvrdp1lpwngfz9-ocaml4.06.1-bap-1.4.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/7i7z8749fxhlaq8p2hawcx8a1h1vjsnz-libbap-master-2018-03-01.drv': 1 dependencies couldn't be built
error: build of '/nix/store/76mr6p2rv33v4gpa4vzvrdp1lpwngfz9-ocaml4.06.1-bap-1.4.0.drv', '/nix/store/7i7z8749fxhlaq8p2hawcx8a1h1vjsnz-libbap-master-2018-03-01.drv' failed
```
