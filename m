From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: 8.8+beta1 -> 8.8.0
Date: Wed, 18 Apr 2018 09:04:37 +0000
Message-ID: <39102.c382317889@nixpkgs.nixlore.dev>
In-Reply-To: <39102@nixpkgs.nixlore.dev>
References: <39102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39102#issuecomment-382317889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39102&attempt_id=61b84e4c-5a9a-49f4-a4fe-d1b46dfabdd5)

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
cannot build derivation '/nix/store/sf8mlwvii6c3lv4yi1a7q2vga033lrxg-lablgtk-2.18.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dr0gxyyplhx5djadxx9anq7sdx6q58r5-coq-8.7.2.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/dr0gxyyplhx5djadxx9anq7sdx6q58r5-coq-8.7.2.drv' failed
```
