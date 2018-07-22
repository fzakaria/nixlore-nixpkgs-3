From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: bigstringaf init; angstrom update; httpaf init
Date: Sun, 22 Jul 2018 07:31:02 +0000
Message-ID: <43958.c406847166@nixpkgs.nixlore.dev>
In-Reply-To: <43958@nixpkgs.nixlore.dev>
References: <43958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43958#issuecomment-406847166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43958&attempt_id=1717d5b7-5a36-42a8-817a-6fdce36c0b30)

Attempted: ocamlPackages.httpaf

Partial log (click to expand)
```
Processing file httpaf.install as httpaf.
post-installation fixup
moving /nix/store/2ixcyxzcjavkg942i8d4pgqba4zrsi7m-ocaml4.06.1-httpaf-0.4.1/doc to /nix/store/2ixcyxzcjavkg942i8d4pgqba4zrsi7m-ocaml4.06.1-httpaf-0.4.1/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/2ixcyxzcjavkg942i8d4pgqba4zrsi7m-ocaml4.06.1-httpaf-0.4.1
shrinking /nix/store/2ixcyxzcjavkg942i8d4pgqba4zrsi7m-ocaml4.06.1-httpaf-0.4.1/lib/ocaml/4.06.1/site-lib/httpaf/httpaf.cmxs
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ixcyxzcjavkg942i8d4pgqba4zrsi7m-ocaml4.06.1-httpaf-0.4.1/lib
patching script interpreter paths in /nix/store/2ixcyxzcjavkg942i8d4pgqba4zrsi7m-ocaml4.06.1-httpaf-0.4.1
checking for references to /build in /nix/store/2ixcyxzcjavkg942i8d4pgqba4zrsi7m-ocaml4.06.1-httpaf-0.4.1...
/nix/store/2ixcyxzcjavkg942i8d4pgqba4zrsi7m-ocaml4.06.1-httpaf-0.4.1
```
