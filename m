From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.vg: 0.9.0 -> 0.9.1
Date: Thu, 25 Oct 2018 06:06:41 +0000
Message-ID: <49091.c432926034@nixpkgs.nixlore.dev>
In-Reply-To: <49091@nixpkgs.nixlore.dev>
References: <49091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49091#issuecomment-432926034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49091&attempt_id=b1b9b797-e8bf-430e-85b3-15480e2d33d5)

Attempted: ocamlPackages.vg

Partial log (click to expand)
```
shrinking /nix/store/skx35ww8bvd9xcnfi1fsj5kir7n6b5zs-ocaml4.06.1-vg-0.9.1/lib/ocaml/4.06.1/site-lib/vg/vgr_svg.cmxs
shrinking /nix/store/skx35ww8bvd9xcnfi1fsj5kir7n6b5zs-ocaml4.06.1-vg-0.9.1/lib/ocaml/4.06.1/site-lib/vg/vgr_pdf.cmxs
shrinking /nix/store/skx35ww8bvd9xcnfi1fsj5kir7n6b5zs-ocaml4.06.1-vg-0.9.1/lib/ocaml/4.06.1/site-lib/vg/vgr_htmlc.cmxs
shrinking /nix/store/skx35ww8bvd9xcnfi1fsj5kir7n6b5zs-ocaml4.06.1-vg-0.9.1/lib/ocaml/4.06.1/site-lib/vg/vg.cmxs
shrinking /nix/store/skx35ww8bvd9xcnfi1fsj5kir7n6b5zs-ocaml4.06.1-vg-0.9.1/bin/vecho
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/skx35ww8bvd9xcnfi1fsj5kir7n6b5zs-ocaml4.06.1-vg-0.9.1/lib  /nix/store/skx35ww8bvd9xcnfi1fsj5kir7n6b5zs-ocaml4.06.1-vg-0.9.1/bin
patching script interpreter paths in /nix/store/skx35ww8bvd9xcnfi1fsj5kir7n6b5zs-ocaml4.06.1-vg-0.9.1
checking for references to /build in /nix/store/skx35ww8bvd9xcnfi1fsj5kir7n6b5zs-ocaml4.06.1-vg-0.9.1...
/nix/store/skx35ww8bvd9xcnfi1fsj5kir7n6b5zs-ocaml4.06.1-vg-0.9.1
```
