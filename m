From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-index: 1.1.6 -> 1.1.7
Date: Tue, 13 Nov 2018 09:35:47 +0000
Message-ID: <50298.c438199186@nixpkgs.nixlore.dev>
In-Reply-To: <50298@nixpkgs.nixlore.dev>
References: <50298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50298#issuecomment-438199186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50298&attempt_id=ed8fe302-c2d8-43ee-b541-762684c34308)

Attempted: ocamlPackages_latest.ocp-index, ocaml-top

Partial log (click to expand)
```
shrinking /nix/store/z7cb2jabw29r9zpk2cwkqn20f71wwvph-ocaml4.07.1-ocp-index-1.1.7/bin/ocp-index
shrinking /nix/store/z7cb2jabw29r9zpk2cwkqn20f71wwvph-ocaml4.07.1-ocp-index-1.1.7/bin/ocp-grep
shrinking /nix/store/z7cb2jabw29r9zpk2cwkqn20f71wwvph-ocaml4.07.1-ocp-index-1.1.7/lib/ocaml/4.07.1/site-lib/ocp-index/lib/indexLib.cmxs
gzipping man pages under /nix/store/z7cb2jabw29r9zpk2cwkqn20f71wwvph-ocaml4.07.1-ocp-index-1.1.7/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7cb2jabw29r9zpk2cwkqn20f71wwvph-ocaml4.07.1-ocp-index-1.1.7/lib  /nix/store/z7cb2jabw29r9zpk2cwkqn20f71wwvph-ocaml4.07.1-ocp-index-1.1.7/bin
patching script interpreter paths in /nix/store/z7cb2jabw29r9zpk2cwkqn20f71wwvph-ocaml4.07.1-ocp-index-1.1.7
checking for references to /build in /nix/store/z7cb2jabw29r9zpk2cwkqn20f71wwvph-ocaml4.07.1-ocp-index-1.1.7...
/nix/store/z7cb2jabw29r9zpk2cwkqn20f71wwvph-ocaml4.07.1-ocp-index-1.1.7
/nix/store/q96n1d4j1fd87d4ncx42smzxmiqhzw5p-ocaml4.06.1-ocaml-top-1.1.5
```
