From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.elpi: 1.0.5 -> 1.1.0
Date: Mon, 15 Oct 2018 14:16:04 +0000
Message-ID: <48464.c429869837@nixpkgs.nixlore.dev>
In-Reply-To: <48464@nixpkgs.nixlore.dev>
References: <48464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48464#issuecomment-429869837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48464&attempt_id=81d45435-6c79-4f16-a8cb-fb5ab7118f29)

Attempted: ocamlPackages.elpi

Partial log (click to expand)
```
Installed /nix/store/jqv6n5zy7sg5fbmzl2nlp2sfhaahd7y8-ocaml4.06.1-elpi-1.1.0/lib/ocaml/4.06.1/site-lib/elpi/META
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jqv6n5zy7sg5fbmzl2nlp2sfhaahd7y8-ocaml4.06.1-elpi-1.1.0
shrinking /nix/store/jqv6n5zy7sg5fbmzl2nlp2sfhaahd7y8-ocaml4.06.1-elpi-1.1.0/bin/elpi
shrinking /nix/store/jqv6n5zy7sg5fbmzl2nlp2sfhaahd7y8-ocaml4.06.1-elpi-1.1.0/lib/ocaml/4.06.1/site-lib/elpi/elpi
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqv6n5zy7sg5fbmzl2nlp2sfhaahd7y8-ocaml4.06.1-elpi-1.1.0/lib  /nix/store/jqv6n5zy7sg5fbmzl2nlp2sfhaahd7y8-ocaml4.06.1-elpi-1.1.0/bin
patching script interpreter paths in /nix/store/jqv6n5zy7sg5fbmzl2nlp2sfhaahd7y8-ocaml4.06.1-elpi-1.1.0
checking for references to /build in /nix/store/jqv6n5zy7sg5fbmzl2nlp2sfhaahd7y8-ocaml4.06.1-elpi-1.1.0...
/nix/store/jqv6n5zy7sg5fbmzl2nlp2sfhaahd7y8-ocaml4.06.1-elpi-1.1.0
```
