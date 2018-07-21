From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_blob: 0.2 -> 0.4.0
Date: Sat, 21 Jul 2018 14:32:21 +0000
Message-ID: <43877.c406800389@nixpkgs.nixlore.dev>
In-Reply-To: <43877@nixpkgs.nixlore.dev>
References: <43877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43877#issuecomment-406800389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43877&attempt_id=795d4212-063e-4c82-b299-96db3d3f0276)

Attempted: ocamlPackages.ppx_blob

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/4pxjd2v6n2npcazrhw0qg6kqxms3gwid-ocaml4.05.0-ppx_blob-0.4.0/doc to /nix/store/4pxjd2v6n2npcazrhw0qg6kqxms3gwid-ocaml4.05.0-ppx_blob-0.4.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/4pxjd2v6n2npcazrhw0qg6kqxms3gwid-ocaml4.05.0-ppx_blob-0.4.0
shrinking /nix/store/4pxjd2v6n2npcazrhw0qg6kqxms3gwid-ocaml4.05.0-ppx_blob-0.4.0/lib/ocaml/4.05.0/site-lib/ppx_blob/ppx.exe
shrinking /nix/store/4pxjd2v6n2npcazrhw0qg6kqxms3gwid-ocaml4.05.0-ppx_blob-0.4.0/lib/ocaml/4.05.0/site-lib/ppx_blob/ppx_blob.cmxs
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4pxjd2v6n2npcazrhw0qg6kqxms3gwid-ocaml4.05.0-ppx_blob-0.4.0/lib
patching script interpreter paths in /nix/store/4pxjd2v6n2npcazrhw0qg6kqxms3gwid-ocaml4.05.0-ppx_blob-0.4.0
checking for references to /build in /nix/store/4pxjd2v6n2npcazrhw0qg6kqxms3gwid-ocaml4.05.0-ppx_blob-0.4.0...
/nix/store/4pxjd2v6n2npcazrhw0qg6kqxms3gwid-ocaml4.05.0-ppx_blob-0.4.0
```
