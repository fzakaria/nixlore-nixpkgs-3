From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 0.88.3 -> 1.0.0
Date: Thu, 19 Jul 2018 17:49:17 +0000
Message-ID: <43819.c406360358@nixpkgs.nixlore.dev>
In-Reply-To: <43819@nixpkgs.nixlore.dev>
References: <43819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43819#issuecomment-406360358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43819&attempt_id=495525c9-9c5a-410e-b7e5-5d9e4074fbab)

Attempted: why3

Partial log (click to expand)
```
checking for rubber... no
configure: WARNING: Cannot find rubber, documentation disabled.
checking for emacs... no
configure: WARNING: Cannot find emacs, compilation of why3.elc disabled.
ocamlfind: Package `num' not found
checking for /nix/store/gcz04mmiya8hl9nlqs1pz56ll6arwn5r-ocaml-4.06.1/lib/ocaml/nums.cma... no
checking for /nix/store/gcz04mmiya8hl9nlqs1pz56ll6arwn5r-ocaml-4.06.1/lib/ocaml/num.cmi... no
configure: error: Library Num not found.
builder for '/nix/store/mwfalgk6zjkf87lcl31k1c4ibmbx8bmz-why3-1.0.0.drv' failed with exit code 1
error: build of '/nix/store/mwfalgk6zjkf87lcl31k1c4ibmbx8bmz-why3-1.0.0.drv' failed
```
