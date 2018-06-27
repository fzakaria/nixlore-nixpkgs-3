From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-top: 1.1.4 -> 1.1.5
Date: Wed, 27 Jun 2018 18:51:38 +0000
Message-ID: <42664.c400791130@nixpkgs.nixlore.dev>
In-Reply-To: <42664@nixpkgs.nixlore.dev>
References: <42664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42664#issuecomment-400791130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42664&attempt_id=172813df-c47b-4432-8428-e0256fb85e05)

Attempted: ocaml-top

Partial log (click to expand)
```
Processing file ocaml-top.install as ocaml-top.
post-installation fixup
moving /nix/store/y905lz3dvxhlfvfikal1nyqmpkppz8n8-ocaml-top-1.1.5/doc to /nix/store/y905lz3dvxhlfvfikal1nyqmpkppz8n8-ocaml-top-1.1.5/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/y905lz3dvxhlfvfikal1nyqmpkppz8n8-ocaml-top-1.1.5
shrinking /nix/store/y905lz3dvxhlfvfikal1nyqmpkppz8n8-ocaml-top-1.1.5/bin/ocaml-top
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y905lz3dvxhlfvfikal1nyqmpkppz8n8-ocaml-top-1.1.5/lib  /nix/store/y905lz3dvxhlfvfikal1nyqmpkppz8n8-ocaml-top-1.1.5/bin
patching script interpreter paths in /nix/store/y905lz3dvxhlfvfikal1nyqmpkppz8n8-ocaml-top-1.1.5
checking for references to /build in /nix/store/y905lz3dvxhlfvfikal1nyqmpkppz8n8-ocaml-top-1.1.5...
/nix/store/y905lz3dvxhlfvfikal1nyqmpkppz8n8-ocaml-top-1.1.5
```
