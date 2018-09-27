From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 1.2.1 -> 1.3.0
Date: Thu, 27 Sep 2018 19:06:35 +0000
Message-ID: <47436.c425208186@nixpkgs.nixlore.dev>
In-Reply-To: <47436@nixpkgs.nixlore.dev>
References: <47436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47436#issuecomment-425208186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47436&attempt_id=c7bc9e0e-5c78-4482-bf76-1fa727edc831)

Attempted: dune

Partial log (click to expand)
```
shrinking /nix/store/gvf5xhp1fm7bw6p5cr8xqvd2r01xlm8d-dune-1.3.0/lib/ocaml/4.06.1/site-lib/dune/_which-program/jbuilder/which_program_jbuilder.cmxs
shrinking /nix/store/gvf5xhp1fm7bw6p5cr8xqvd2r01xlm8d-dune-1.3.0/lib/ocaml/4.06.1/site-lib/dune/_dsexp/dsexp.cmxs
shrinking /nix/store/gvf5xhp1fm7bw6p5cr8xqvd2r01xlm8d-dune-1.3.0/lib/ocaml/4.06.1/site-lib/dune/_stdune/stdune.cmxs
shrinking /nix/store/gvf5xhp1fm7bw6p5cr8xqvd2r01xlm8d-dune-1.3.0/lib/ocaml/4.06.1/site-lib/dune/configurator/configurator.cmxs
gzipping man pages under /nix/store/gvf5xhp1fm7bw6p5cr8xqvd2r01xlm8d-dune-1.3.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gvf5xhp1fm7bw6p5cr8xqvd2r01xlm8d-dune-1.3.0/lib  /nix/store/gvf5xhp1fm7bw6p5cr8xqvd2r01xlm8d-dune-1.3.0/bin
patching script interpreter paths in /nix/store/gvf5xhp1fm7bw6p5cr8xqvd2r01xlm8d-dune-1.3.0
checking for references to /build in /nix/store/gvf5xhp1fm7bw6p5cr8xqvd2r01xlm8d-dune-1.3.0...
/nix/store/gvf5xhp1fm7bw6p5cr8xqvd2r01xlm8d-dune-1.3.0
```
