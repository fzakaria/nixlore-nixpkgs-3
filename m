From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: fix installation of OCaml libraries
Date: Sun, 15 Apr 2018 16:52:23 +0000
Message-ID: <38969.c381420849@nixpkgs.nixlore.dev>
In-Reply-To: <38969@nixpkgs.nixlore.dev>
References: <38969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38969#issuecomment-381420849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38969&attempt_id=bb5c29f1-314b-474d-b081-8cc9c3cbf210)

Attempted: coq

Partial log (click to expand)
```
make[2]: Leaving directory '/build/ocaml-4.05.0'
make[1]: *** [Makefile:465: opt.opt] Error 2
make[1]: Leaving directory '/build/ocaml-4.05.0'
make: *** [Makefile:531: world.opt] Error 2
builder for '/nix/store/ajqgdzi3mmwacpk8mzfja0ivpxhdxwsh-ocaml-4.05.0.drv' failed with exit code 2
cannot build derivation '/nix/store/7jxml82rf7wmiy5q8s2mgvlr75fn3cdw-camlp5-7.05.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5x5n70dmc57054071j059pk0gpjdhvp3-ocaml-findlib-1.7.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cziq47yh454yrfhsgs8q7qjvr1ka8lal-lablgtk-2.18.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/89ms9zln8wrpvl4lvz4b3n6434lyd86h-coq-8.7.2.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/89ms9zln8wrpvl4lvz4b3n6434lyd86h-coq-8.7.2.drv' failed
```
