From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.csv: 2.1 -> 2.2
Date: Thu, 29 Nov 2018 13:22:47 +0000
Message-ID: <50683.c442831655@nixpkgs.nixlore.dev>
In-Reply-To: <50683@nixpkgs.nixlore.dev>
References: <50683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50683#issuecomment-442831655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50683&attempt_id=6e5ac9ea-e204-45ea-9bff-9dfd6e071a03)

Attempted: ocamlPackages.csv

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/z92966zy9nq42vampz49kjbba6y9kwgx-ocaml4.06.1-csv-2.2/doc to /nix/store/z92966zy9nq42vampz49kjbba6y9kwgx-ocaml4.06.1-csv-2.2/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/z92966zy9nq42vampz49kjbba6y9kwgx-ocaml4.06.1-csv-2.2
shrinking /nix/store/z92966zy9nq42vampz49kjbba6y9kwgx-ocaml4.06.1-csv-2.2/lib/ocaml/4.06.1/site-lib/csv/csv.cmxs
shrinking /nix/store/z92966zy9nq42vampz49kjbba6y9kwgx-ocaml4.06.1-csv-2.2/bin/csvtool
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z92966zy9nq42vampz49kjbba6y9kwgx-ocaml4.06.1-csv-2.2/lib  /nix/store/z92966zy9nq42vampz49kjbba6y9kwgx-ocaml4.06.1-csv-2.2/bin
patching script interpreter paths in /nix/store/z92966zy9nq42vampz49kjbba6y9kwgx-ocaml4.06.1-csv-2.2
checking for references to /build in /nix/store/z92966zy9nq42vampz49kjbba6y9kwgx-ocaml4.06.1-csv-2.2...
/nix/store/z92966zy9nq42vampz49kjbba6y9kwgx-ocaml4.06.1-csv-2.2
```
