From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-migrate-parsetree: 1.0.7 -> 1.0.11
Date: Thu, 05 Jul 2018 08:50:25 +0000
Message-ID: <42829.c402651770@nixpkgs.nixlore.dev>
In-Reply-To: <42829@nixpkgs.nixlore.dev>
References: <42829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42829#issuecomment-402651770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42829&attempt_id=7f0527c7-bc10-4c3c-bccb-6d759d6c8d3d)

Attempted: ocamlPackages.ocaml-migrate-parsetree

Partial log (click to expand)
```
moving /nix/store/1w95iawq7qzdw8k8i68w6p2b8r99cd0y-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11/doc to /nix/store/1w95iawq7qzdw8k8i68w6p2b8r99cd0y-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/1w95iawq7qzdw8k8i68w6p2b8r99cd0y-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11
shrinking /nix/store/1w95iawq7qzdw8k8i68w6p2b8r99cd0y-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11/lib/ocaml/4.05.0/site-lib/ocaml-migrate-parsetree-ocamlbuild/migrate_parsetree_ocamlbuild.cmxs
shrinking /nix/store/1w95iawq7qzdw8k8i68w6p2b8r99cd0y-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11/lib/ocaml/4.05.0/site-lib/ocaml-migrate-parsetree/driver-main/migrate_parsetree_driver_main.cmxs
shrinking /nix/store/1w95iawq7qzdw8k8i68w6p2b8r99cd0y-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11/lib/ocaml/4.05.0/site-lib/ocaml-migrate-parsetree/migrate_parsetree.cmxs
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1w95iawq7qzdw8k8i68w6p2b8r99cd0y-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11/lib
patching script interpreter paths in /nix/store/1w95iawq7qzdw8k8i68w6p2b8r99cd0y-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11
checking for references to /build in /nix/store/1w95iawq7qzdw8k8i68w6p2b8r99cd0y-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11...
/nix/store/1w95iawq7qzdw8k8i68w6p2b8r99cd0y-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11
```
