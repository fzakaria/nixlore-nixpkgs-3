From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 1.6.4 -> 1.7.0
Date: Tue, 24 Apr 2018 18:56:34 +0000
Message-ID: <39415.c384042396@nixpkgs.nixlore.dev>
In-Reply-To: <39415@nixpkgs.nixlore.dev>
References: <39415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39415#issuecomment-384042396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39415&attempt_id=58a6dc65-6d0f-4130-bd77-77b1a3d012f7)

Attempted: coqPackages.ssreflect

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
cannot build derivation '/nix/store/aar9pnkd64mnh9w6pcvvd8r7w82lgag5-coq8.7-ssreflect-1.7.0.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/aar9pnkd64mnh9w6pcvvd8r7w82lgag5-coq8.7-ssreflect-1.7.0.drv' failed
```
