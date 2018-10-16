From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 1.3.0 -> 1.4.0
Date: Tue, 16 Oct 2018 07:51:37 +0000
Message-ID: <48540.c430137206@nixpkgs.nixlore.dev>
In-Reply-To: <48540@nixpkgs.nixlore.dev>
References: <48540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48540#issuecomment-430137206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48540&attempt_id=edf669c0-5706-4848-a1c0-784345a66bfc)

Attempted: dune

Partial log (click to expand)
```
shrinking /nix/store/byf8f5nbzyk08w875qymb98l3w64ccig-dune-1.4.0/lib/ocaml/4.06.1/site-lib/dune/_stdune/stdune.cmxs
shrinking /nix/store/byf8f5nbzyk08w875qymb98l3w64ccig-dune-1.4.0/lib/ocaml/4.06.1/site-lib/dune/_ocaml_config/ocaml_config.cmxs
shrinking /nix/store/byf8f5nbzyk08w875qymb98l3w64ccig-dune-1.4.0/lib/ocaml/4.06.1/site-lib/dune/_dune_lang/dune_lang.cmxs
shrinking /nix/store/byf8f5nbzyk08w875qymb98l3w64ccig-dune-1.4.0/lib/ocaml/4.06.1/site-lib/dune/_caml/dune_caml.cmxs
gzipping man pages under /nix/store/byf8f5nbzyk08w875qymb98l3w64ccig-dune-1.4.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/byf8f5nbzyk08w875qymb98l3w64ccig-dune-1.4.0/lib  /nix/store/byf8f5nbzyk08w875qymb98l3w64ccig-dune-1.4.0/bin
patching script interpreter paths in /nix/store/byf8f5nbzyk08w875qymb98l3w64ccig-dune-1.4.0
checking for references to /build in /nix/store/byf8f5nbzyk08w875qymb98l3w64ccig-dune-1.4.0...
/nix/store/byf8f5nbzyk08w875qymb98l3w64ccig-dune-1.4.0
```
