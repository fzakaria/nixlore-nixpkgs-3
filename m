From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 1.2.2 -> 2.0.0
Date: Thu, 06 Sep 2018 17:23:13 +0000
Message-ID: <45806.c419175009@nixpkgs.nixlore.dev>
In-Reply-To: <45806@nixpkgs.nixlore.dev>
References: <45806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45806#issuecomment-419175009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45806&attempt_id=47b4e40e-9420-4025-af3d-cb9206bdb29d)

Attempted: opam_1_2

Partial log (click to expand)
```
make[3]: *** [../Makefile:74: unix.cmxs] Error 2
make[3]: Leaving directory '/build/ocaml-4.05.0/otherlibs/unix'
make[2]: *** [Makefile:1055: otherlibrariesopt] Error 2
make[2]: Leaving directory '/build/ocaml-4.05.0'
make[1]: *** [Makefile:465: opt.opt] Error 2
make[1]: Leaving directory '/build/ocaml-4.05.0'
make: *** [Makefile:531: world.opt] Error 2
builder for '/nix/store/a7br4i8030if6yd6sgfmyjd6qr5q9g8n-ocaml-4.05.0.drv' failed with exit code 2
cannot build derivation '/nix/store/i6z134gqcvnj63h1jci5l43ls779bq6x-opam-1.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/i6z134gqcvnj63h1jci5l43ls779bq6x-opam-1.2.2.drv' failed
```
