From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune: 1.1.1 -> 1.2.1
Date: Fri, 21 Sep 2018 08:40:07 +0000
Message-ID: <47074.c423459510@nixpkgs.nixlore.dev>
In-Reply-To: <47074@nixpkgs.nixlore.dev>
References: <47074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47074#issuecomment-423459510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47074&attempt_id=15dc36f7-ef01-445b-b8de-63f4aebbdecd)

Attempted: pyre

Partial log (click to expand)
```
-> stderr:
Fatal error: exception (runtime-lib/runtime.ml.E "comparison failed"
  ((switch true) vs (switch false) (Loc src/config/discover.ml:205:15)))
Raised at file "src/configurator.ml", line 511, characters 13-22
Called from file "src/config/discover.ml", line 136, characters 2-1023
make: *** [Makefile:5: default] Error 1
builder for '/nix/store/6dh8xxpdcx9n0h5jhn1nhvhwbyv0pgyg-ocaml4.06.1-core-0.11.2.drv' failed with exit code 2
cannot build derivation '/nix/store/qi7irnp5dq96av6j8q9j2qab5wdxlbdd-pyre-0.0.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yf52q748f17ch10yn9794lrgdjhgpl6n-pyre-check-0.0.11.drv': 1 dependencies couldn't be built
error: build of '/nix/store/yf52q748f17ch10yn9794lrgdjhgpl6n-pyre-check-0.0.11.drv' failed
```
