From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.vg: 0.9.0 -> 0.9.1
Date: Thu, 25 Oct 2018 06:07:00 +0000
Message-ID: <49091.c432926095@nixpkgs.nixlore.dev>
In-Reply-To: <49091@nixpkgs.nixlore.dev>
References: <49091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49091#issuecomment-432926095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49091&attempt_id=652bca4c-f58c-4e5c-b4e0-bb5ad9b28784)

Attempted: ocamlPackages.vg

Partial log (click to expand)
```
ocamlfind ocamlopt -linkpkg -g -package uutf -package otfm -package gg -package bytes -package uchar -package result -I src -I test src/vg.cmx src/vgr_pdf.cmx test/vecho.cmx -o test/vecho.native
# No parallelism done
installing
Processing file vg.install as vg.
post-installation fixup
moving /nix/store/b0j0i8834vdj2ilczx0sq7rj0aq8qhyk-ocaml4.06.1-vg-0.9.1/doc to /nix/store/b0j0i8834vdj2ilczx0sq7rj0aq8qhyk-ocaml4.06.1-vg-0.9.1/share/doc
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b0j0i8834vdj2ilczx0sq7rj0aq8qhyk-ocaml4.06.1-vg-0.9.1/lib  /nix/store/b0j0i8834vdj2ilczx0sq7rj0aq8qhyk-ocaml4.06.1-vg-0.9.1/bin
patching script interpreter paths in /nix/store/b0j0i8834vdj2ilczx0sq7rj0aq8qhyk-ocaml4.06.1-vg-0.9.1
/nix/store/b0j0i8834vdj2ilczx0sq7rj0aq8qhyk-ocaml4.06.1-vg-0.9.1
```
