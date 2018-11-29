From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.csv: 2.1 -> 2.2
Date: Thu, 29 Nov 2018 13:21:37 +0000
Message-ID: <50683.c442831288@nixpkgs.nixlore.dev>
In-Reply-To: <50683@nixpkgs.nixlore.dev>
References: <50683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50683#issuecomment-442831288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50683&attempt_id=ddbdcb96-77e3-4342-9ca8-eaa5a6df3bf2)

Attempted: ocamlPackages.csv

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/px0z0ikrjjk9lzhrbjgzpbw2nap37zhj-ocaml4.06.1-csv-2.2/doc to /nix/store/px0z0ikrjjk9lzhrbjgzpbw2nap37zhj-ocaml4.06.1-csv-2.2/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/px0z0ikrjjk9lzhrbjgzpbw2nap37zhj-ocaml4.06.1-csv-2.2
shrinking /nix/store/px0z0ikrjjk9lzhrbjgzpbw2nap37zhj-ocaml4.06.1-csv-2.2/bin/csvtool
shrinking /nix/store/px0z0ikrjjk9lzhrbjgzpbw2nap37zhj-ocaml4.06.1-csv-2.2/lib/ocaml/4.06.1/site-lib/csv/csv.cmxs
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/px0z0ikrjjk9lzhrbjgzpbw2nap37zhj-ocaml4.06.1-csv-2.2/lib  /nix/store/px0z0ikrjjk9lzhrbjgzpbw2nap37zhj-ocaml4.06.1-csv-2.2/bin
patching script interpreter paths in /nix/store/px0z0ikrjjk9lzhrbjgzpbw2nap37zhj-ocaml4.06.1-csv-2.2
checking for references to /build in /nix/store/px0z0ikrjjk9lzhrbjgzpbw2nap37zhj-ocaml4.06.1-csv-2.2...
/nix/store/px0z0ikrjjk9lzhrbjgzpbw2nap37zhj-ocaml4.06.1-csv-2.2
```
