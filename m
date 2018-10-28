From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.menhir: 20170712 -> 20181026
Date: Sun, 28 Oct 2018 20:59:57 +0000
Message-ID: <49349.c433740943@nixpkgs.nixlore.dev>
In-Reply-To: <49349@nixpkgs.nixlore.dev>
References: <49349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49349#issuecomment-433740943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49349&attempt_id=c1083ed9-eaea-4714-84e1-f3cda4d4e7dc)

Attempted: ocamlPackages.menhir

Partial log (click to expand)
```
wrong ELF type
gzipping man pages under /nix/store/gmx819m7vxm1cql62xlvhs7ira178x1r-menhir-20181026/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gmx819m7vxm1cql62xlvhs7ira178x1r-menhir-20181026/lib  /nix/store/gmx819m7vxm1cql62xlvhs7ira178x1r-menhir-20181026/bin
patching script interpreter paths in /nix/store/gmx819m7vxm1cql62xlvhs7ira178x1r-menhir-20181026
/nix/store/gmx819m7vxm1cql62xlvhs7ira178x1r-menhir-20181026/share/doc/menhir/demos/obsolete/ocamldep.wrapper: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/69z8hbbba1w59nbcylfglsh4lvb9fnc5-ocaml-4.06.1/bin/ocaml"
checking for references to /build in /nix/store/gmx819m7vxm1cql62xlvhs7ira178x1r-menhir-20181026...
wrong ELF type
wrong ELF type
/nix/store/gmx819m7vxm1cql62xlvhs7ira178x1r-menhir-20181026
```
