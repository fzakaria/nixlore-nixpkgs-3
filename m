From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xtmpl: 0.16.0 -> 0.17.0
Date: Tue, 10 Jul 2018 23:11:41 +0000
Message-ID: <43304.c403994408@nixpkgs.nixlore.dev>
In-Reply-To: <43304@nixpkgs.nixlore.dev>
References: <43304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43304#issuecomment-403994408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43304&attempt_id=af6bbc00-7d90-459d-bf8c-bdd743850d54)

Attempted: stog

Partial log (click to expand)
```
       File "src/ssl/lwt_ssl.mli", line 62, characters 0-54:
         Expected declaration
       File "src/ssl/lwt_ssl.ml", line 101, characters 4-8:
         Actual declaration
Command exited with code 2.
E: Failure("Command ''/nix/store/b6qr4p56ls54dhd8d531vay6ci12d4xp-ocamlbuild-0.12.0/bin/ocamlbuild' src/core/lwt.cma src/core/lwt.cmxa src/core/lwt.a src/core/lwt.cmxs src/logger/lwt-log.cma src/logger/lwt-log.cmxa src/logger/lwt-log.a src/logger/lwt-log.cmxs src/unix/liblwt-unix_stubs.a src/unix/dlllwt-unix_stubs.so src/unix/lwt-unix.cma src/unix/lwt-unix.cmxa src/unix/lwt-unix.a src/unix/lwt-unix.cmxs src/simple_top/lwt-simple-top.cma src/simple_top/lwt-simple-top.cmxa src/simple_top/lwt-simple-top.a src/simple_top/lwt-simple-top.cmxs src/react/lwt-react.cma src/react/lwt-react.cmxa src/react/lwt-react.a src/react/lwt-react.cmxs src/preemptive/lwt-preemptive.cma src/preemptive/lwt-preemptive.cmxa src/preemptive/lwt-preemptive.a src/preemptive/lwt-preemptive.cmxs src/glib/liblwt-glib_stubs.a src/glib/dlllwt-glib_stubs.so src/glib/lwt-glib.cma src/glib/lwt-glib.cmxa src/glib/lwt-glib.a src/glib/lwt-glib.cmxs src/ssl/lwt-ssl.cma src/ssl/lwt-ssl.cmxa src/ssl/lwt-ssl.a src/ssl/lwt-ssl.cmxs src/camlp4/lwt-syntax.cma src/camlp4/lwt-syntax.cmxa src/camlp4/lwt-syntax.a src/camlp4/lwt-syntax.cmxs src/camlp4/lwt-syntax-options.cma src/camlp4/lwt-syntax-options.cmxa src/camlp4/lwt-syntax-options.a src/camlp4/lwt-syntax-options.cmxs src/camlp4/lwt-syntax-log.cma src/camlp4/lwt-syntax-log.cmxa src/camlp4/lwt-syntax-log.a src/camlp4/lwt-syntax-log.cmxs src/ppx/ppx.cma src/ppx/ppx.cmxa src/ppx/ppx.a src/ppx/ppx.cmxs src/ppx/ppx_lwt_ex.native doc/examples/unix/logging.native doc/examples/unix/relay.native doc/examples/unix/parallelize.native -use-ocamlfind -plugin-tags 'package(cppo_ocamlbuild)' -tag debug' terminated with error code 10")
make: *** [Makefile:33: build] Error 1
builder for '/nix/store/rx5dsfbiig4ijlyk8py75rkz5mhh3gmy-ocaml-lwt-2.7.1.drv' failed with exit code 2
cannot build derivation '/nix/store/1nb3kyxdk3mc3jdx6j4qfqg5y0wxw9bi-stog-0.17.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/1nb3kyxdk3mc3jdx6j4qfqg5y0wxw9bi-stog-0.17.0.drv' failed
```
