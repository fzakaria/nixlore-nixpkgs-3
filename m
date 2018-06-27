From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.ocp-index: 1.1.5 -> 1.1.6
Date: Wed, 27 Jun 2018 14:56:28 +0000
Message-ID: <42630.c400703123@nixpkgs.nixlore.dev>
In-Reply-To: <42630@nixpkgs.nixlore.dev>
References: <42630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42630#issuecomment-400703123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42630&attempt_id=90af081f-3956-4ccb-b986-45389f84b8fd)

Attempted: ocamlPackages.ocp-index, ocamlPackages.ocp-indent, ocamlPackages.ocp-build, ocaml-top

Partial log (click to expand)
```
Processing file ocaml-top.install as ocaml-top.
post-installation fixup
moving /nix/store/ma3wyx7lcl5dy0j59vfa2fvc395kf6rs-ocaml-top-1.1.4/doc to /nix/store/ma3wyx7lcl5dy0j59vfa2fvc395kf6rs-ocaml-top-1.1.4/share/doc
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ma3wyx7lcl5dy0j59vfa2fvc395kf6rs-ocaml-top-1.1.4/lib  /nix/store/ma3wyx7lcl5dy0j59vfa2fvc395kf6rs-ocaml-top-1.1.4/bin
patching script interpreter paths in /nix/store/ma3wyx7lcl5dy0j59vfa2fvc395kf6rs-ocaml-top-1.1.4
/nix/store/y44wl3gpckz7k18yyx3saywp70kk9ayd-ocaml4.05.0-ocp-index-1.1.6
/nix/store/byd81ls3g9hbc38lhnca7srqmimmnprd-ocaml4.05.0-ocp-indent-1.6.1
/nix/store/f808glq9ak6lwmz5libkm3l7r4gk8jf4-ocaml4.05.0-ocp-build-1.99.19-beta
/nix/store/ma3wyx7lcl5dy0j59vfa2fvc395kf6rs-ocaml-top-1.1.4
```
