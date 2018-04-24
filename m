From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 1.6.4 -> 1.7.0
Date: Tue, 24 Apr 2018 19:12:41 +0000
Message-ID: <39415.c384047108@nixpkgs.nixlore.dev>
In-Reply-To: <39415@nixpkgs.nixlore.dev>
References: <39415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39415#issuecomment-384047108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39415&attempt_id=8d7a8ad7-47c9-4991-acda-754cb71464cd)

Attempted: coqPackages.mathcomp

Partial log (click to expand)
```
make[1]: *** [Makefile:465: opt.opt] Error 2
make[1]: Leaving directory '/build/ocaml-4.05.0'
make: *** [Makefile:531: world.opt] Error 2
builder for '/nix/store/ajqgdzi3mmwacpk8mzfja0ivpxhdxwsh-ocaml-4.05.0.drv' failed with exit code 2
cannot build derivation '/nix/store/7jxml82rf7wmiy5q8s2mgvlr75fn3cdw-camlp5-7.05.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5x5n70dmc57054071j059pk0gpjdhvp3-ocaml-findlib-1.7.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v6c7iad3d7pq047z1bh2fcmc21abq19d-lablgtk-2.18.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6hr9fswrh237lcngn185j8r27zr70h22-coq-8.7.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0nz8hyiinwr53qzpliv611sa375bdrwq-coq8.7-mathcomp-1.7.0.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0nz8hyiinwr53qzpliv611sa375bdrwq-coq8.7-mathcomp-1.7.0.drv' failed
```
