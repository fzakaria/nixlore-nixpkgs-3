From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_blob: 0.2 -> 0.4.0
Date: Sat, 21 Jul 2018 14:32:17 +0000
Message-ID: <43877.c406800384@nixpkgs.nixlore.dev>
In-Reply-To: <43877@nixpkgs.nixlore.dev>
References: <43877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43877#issuecomment-406800384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43877&attempt_id=78d5d93f-e68d-45d6-8aa4-92960bd52e24)

Attempted: ocamlPackages.ppx_blob

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/b8jbj0zdrbw8xpkaz5zy0chrlybb21vk-ocaml4.06.1-ppx_blob-0.4.0/doc to /nix/store/b8jbj0zdrbw8xpkaz5zy0chrlybb21vk-ocaml4.06.1-ppx_blob-0.4.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/b8jbj0zdrbw8xpkaz5zy0chrlybb21vk-ocaml4.06.1-ppx_blob-0.4.0
shrinking /nix/store/b8jbj0zdrbw8xpkaz5zy0chrlybb21vk-ocaml4.06.1-ppx_blob-0.4.0/lib/ocaml/4.06.1/site-lib/ppx_blob/ppx.exe
shrinking /nix/store/b8jbj0zdrbw8xpkaz5zy0chrlybb21vk-ocaml4.06.1-ppx_blob-0.4.0/lib/ocaml/4.06.1/site-lib/ppx_blob/ppx_blob.cmxs
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8jbj0zdrbw8xpkaz5zy0chrlybb21vk-ocaml4.06.1-ppx_blob-0.4.0/lib
patching script interpreter paths in /nix/store/b8jbj0zdrbw8xpkaz5zy0chrlybb21vk-ocaml4.06.1-ppx_blob-0.4.0
checking for references to /build in /nix/store/b8jbj0zdrbw8xpkaz5zy0chrlybb21vk-ocaml4.06.1-ppx_blob-0.4.0...
/nix/store/b8jbj0zdrbw8xpkaz5zy0chrlybb21vk-ocaml4.06.1-ppx_blob-0.4.0
```
