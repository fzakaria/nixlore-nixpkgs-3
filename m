From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opam-file-format: 2.0.0-rc2 -> 2.0.0
Date: Thu, 29 Nov 2018 13:18:34 +0000
Message-ID: <50673.c442830321@nixpkgs.nixlore.dev>
In-Reply-To: <50673@nixpkgs.nixlore.dev>
References: <50673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50673#issuecomment-442830321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50673&attempt_id=99720239-d7ed-4f08-82b0-b8a4da0befd9)

Attempted: ocamlPackages.opam-file-format

Partial log (click to expand)
```
mkdir -p /nix/store/nlrv02c5nk45yz95p7imwg8yzc6s02r7-ocaml4.06.1-opam-file-format-2.0.0/lib/ocaml/4.06.1/site-lib//opam-file-format
install -m 0644 \
  src/opamLexer.cmi src/opamParser.cmi src/opamPrinter.cmi src/opamBaseParser.cmi src/opamParserTypes.cmi src/opamPrinter.cmo src/opamLexer.cmo src/opamParser.cmo src/opamBaseParser.cmo src/opamParser.cmx src/opamLexer.cmx src/opamPrinter.cmx src/opamBaseParser.cmx src/opam-file-format.a src/opam-file-format.cma src/opam-file-format.cmxa src/opam-file-format.cmxs \
    src/META \
  /nix/store/nlrv02c5nk45yz95p7imwg8yzc6s02r7-ocaml4.06.1-opam-file-format-2.0.0/lib/ocaml/4.06.1/site-lib//opam-file-format/
post-installation fixup
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nlrv02c5nk45yz95p7imwg8yzc6s02r7-ocaml4.06.1-opam-file-format-2.0.0/lib
patching script interpreter paths in /nix/store/nlrv02c5nk45yz95p7imwg8yzc6s02r7-ocaml4.06.1-opam-file-format-2.0.0
/nix/store/nlrv02c5nk45yz95p7imwg8yzc6s02r7-ocaml4.06.1-opam-file-format-2.0.0
```
