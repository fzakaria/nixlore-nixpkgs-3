From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xtmpl: 0.16.0 -> 0.17.0
Date: Tue, 10 Jul 2018 23:08:16 +0000
Message-ID: <43304.c403993852@nixpkgs.nixlore.dev>
In-Reply-To: <43304@nixpkgs.nixlore.dev>
References: <43304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43304#issuecomment-403993852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43304&attempt_id=3f61f4c2-05fc-4892-b431-3a2a07a18dd3)

Attempted: ocamlPackages.xtmpl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ksca610k398w2lgimgg0xb61aa2ywfzq-js_of_ocaml-ppx-3.1.0
shrinking /nix/store/ksca610k398w2lgimgg0xb61aa2ywfzq-js_of_ocaml-ppx-3.1.0/lib/ocaml/4.06.1/site-lib/js_of_ocaml-ppx/ppx.exe
shrinking /nix/store/ksca610k398w2lgimgg0xb61aa2ywfzq-js_of_ocaml-ppx-3.1.0/lib/ocaml/4.06.1/site-lib/js_of_ocaml-ppx/ppx_js
shrinking /nix/store/ksca610k398w2lgimgg0xb61aa2ywfzq-js_of_ocaml-ppx-3.1.0/lib/ocaml/4.06.1/site-lib/js_of_ocaml-ppx/ppx_js.cmxs
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ksca610k398w2lgimgg0xb61aa2ywfzq-js_of_ocaml-ppx-3.1.0/lib
patching script interpreter paths in /nix/store/ksca610k398w2lgimgg0xb61aa2ywfzq-js_of_ocaml-ppx-3.1.0
checking for references to /build in /nix/store/ksca610k398w2lgimgg0xb61aa2ywfzq-js_of_ocaml-ppx-3.1.0...
cannot build derivation '/nix/store/vmklkvwcpibs3i4rnrgdzdwz5har9a1i-ocaml4.06.1-xtmpl-0.17.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vmklkvwcpibs3i4rnrgdzdwz5har9a1i-ocaml4.06.1-xtmpl-0.17.0.drv' failed
```
