From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-migrate-parsetree: 1.0.7 -> 1.0.11
Date: Thu, 05 Jul 2018 08:50:40 +0000
Message-ID: <42829.c402651843@nixpkgs.nixlore.dev>
In-Reply-To: <42829@nixpkgs.nixlore.dev>
References: <42829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42829#issuecomment-402651843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42829&attempt_id=474dd437-210a-406a-a7b4-7d5ea2ff6e8b)

Attempted: ocamlPackages.ocaml-migrate-parsetree

Partial log (click to expand)
```
moving /nix/store/fa3ph6qkxq3yzn43c9rxy4qdbp6gf9mk-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11/doc to /nix/store/fa3ph6qkxq3yzn43c9rxy4qdbp6gf9mk-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/fa3ph6qkxq3yzn43c9rxy4qdbp6gf9mk-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11
shrinking /nix/store/fa3ph6qkxq3yzn43c9rxy4qdbp6gf9mk-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11/lib/ocaml/4.06.1/site-lib/ocaml-migrate-parsetree-ocamlbuild/migrate_parsetree_ocamlbuild.cmxs
shrinking /nix/store/fa3ph6qkxq3yzn43c9rxy4qdbp6gf9mk-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11/lib/ocaml/4.06.1/site-lib/ocaml-migrate-parsetree/driver-main/migrate_parsetree_driver_main.cmxs
shrinking /nix/store/fa3ph6qkxq3yzn43c9rxy4qdbp6gf9mk-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11/lib/ocaml/4.06.1/site-lib/ocaml-migrate-parsetree/migrate_parsetree.cmxs
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fa3ph6qkxq3yzn43c9rxy4qdbp6gf9mk-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11/lib
patching script interpreter paths in /nix/store/fa3ph6qkxq3yzn43c9rxy4qdbp6gf9mk-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11
checking for references to /build in /nix/store/fa3ph6qkxq3yzn43c9rxy4qdbp6gf9mk-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11...
/nix/store/fa3ph6qkxq3yzn43c9rxy4qdbp6gf9mk-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11
```
