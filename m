From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.contribs.containers: make available for Coq 8.8
Date: Wed, 25 Apr 2018 07:00:48 +0000
Message-ID: <39469.c384181072@nixpkgs.nixlore.dev>
In-Reply-To: <39469@nixpkgs.nixlore.dev>
References: <39469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39469#issuecomment-384181072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39469&attempt_id=5445fdd9-9076-4c81-b66e-b83ff58c3f36)

Attempted: coqPackages_8_8.contribs.containers

Partial log (click to expand)
```
make[1]: *** [Makefile:465: opt.opt] Error 2
make[1]: Leaving directory '/build/ocaml-4.05.0'
make: *** [Makefile:531: world.opt] Error 2
builder for '/nix/store/ajqgdzi3mmwacpk8mzfja0ivpxhdxwsh-ocaml-4.05.0.drv' failed with exit code 2
cannot build derivation '/nix/store/7jxml82rf7wmiy5q8s2mgvlr75fn3cdw-camlp5-7.05.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5x5n70dmc57054071j059pk0gpjdhvp3-ocaml-findlib-1.7.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8zqifwva8ryrwca3aa3lic8lb0hf8lz1-lablgtk-2.18.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sbv2ssgcj5985anrg35ja5adwlwdz148-coq-8.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jwdbm8jac7qn4b975f13phh1badimsz4-coq8.8-containers-20180330.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jwdbm8jac7qn4b975f13phh1badimsz4-coq8.8-containers-20180330.drv' failed
```
