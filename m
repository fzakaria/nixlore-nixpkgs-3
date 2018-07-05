From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-migrate-parsetree: 1.0.7 -> 1.0.11
Date: Thu, 05 Jul 2018 08:50:11 +0000
Message-ID: <42829.c402651704@nixpkgs.nixlore.dev>
In-Reply-To: <42829@nixpkgs.nixlore.dev>
References: <42829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42829#issuecomment-402651704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42829&attempt_id=a45b90bd-bd27-4da1-9d50-b58230bdb9e0)

Attempted: ocamlPackages.ocaml-migrate-parsetree

Partial log (click to expand)
```
jbuilder build @install
installing
Processing file ocaml-migrate-parsetree-ocamlbuild.install as ocaml-migrate-parsetree-ocamlbuild.
Processing file ocaml-migrate-parsetree.install as ocaml-migrate-parsetree.
post-installation fixup
moving /nix/store/crpa3mxkla98qw2y3gxwnysrw28kn8hl-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11/doc to /nix/store/crpa3mxkla98qw2y3gxwnysrw28kn8hl-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11/share/doc
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/crpa3mxkla98qw2y3gxwnysrw28kn8hl-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11/lib
patching script interpreter paths in /nix/store/crpa3mxkla98qw2y3gxwnysrw28kn8hl-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11
/nix/store/crpa3mxkla98qw2y3gxwnysrw28kn8hl-ocaml4.05.0-ocaml-migrate-parsetree-1.0.11
```
