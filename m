From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bos: 0.1.6 -> 0.2.0
Date: Sat, 10 Nov 2018 10:32:04 +0000
Message-ID: <50030.c437574222@nixpkgs.nixlore.dev>
In-Reply-To: <50030@nixpkgs.nixlore.dev>
References: <50030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50030#issuecomment-437574222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50030&attempt_id=408282ad-da8f-45c4-9a89-7fde2883874f)

Attempted: ocamlPackages.bos

Partial log (click to expand)
```
moving /nix/store/2ak1482f340xvvjm7rkh014x68b5dr7g-ocaml4.06.1-bos-0.2.0/doc to /nix/store/2ak1482f340xvvjm7rkh014x68b5dr7g-ocaml4.06.1-bos-0.2.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/2ak1482f340xvvjm7rkh014x68b5dr7g-ocaml4.06.1-bos-0.2.0
shrinking /nix/store/2ak1482f340xvvjm7rkh014x68b5dr7g-ocaml4.06.1-bos-0.2.0/lib/ocaml/4.06.1/site-lib/bos/bos_top.cmxs
shrinking /nix/store/2ak1482f340xvvjm7rkh014x68b5dr7g-ocaml4.06.1-bos-0.2.0/lib/ocaml/4.06.1/site-lib/bos/bos_setup.cmxs
shrinking /nix/store/2ak1482f340xvvjm7rkh014x68b5dr7g-ocaml4.06.1-bos-0.2.0/lib/ocaml/4.06.1/site-lib/bos/bos.cmxs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ak1482f340xvvjm7rkh014x68b5dr7g-ocaml4.06.1-bos-0.2.0/lib
patching script interpreter paths in /nix/store/2ak1482f340xvvjm7rkh014x68b5dr7g-ocaml4.06.1-bos-0.2.0
checking for references to /build in /nix/store/2ak1482f340xvvjm7rkh014x68b5dr7g-ocaml4.06.1-bos-0.2.0...
/nix/store/2ak1482f340xvvjm7rkh014x68b5dr7g-ocaml4.06.1-bos-0.2.0
```
