From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odoc: fix resolution of odoc.css
Date: Fri, 28 Sep 2018 09:20:32 +0000
Message-ID: <47458.c425376363@nixpkgs.nixlore.dev>
In-Reply-To: <47458@nixpkgs.nixlore.dev>
References: <47458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47458#issuecomment-425376363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47458&attempt_id=671e6dc8-2a1a-41f7-b06a-861a7a0da67e)

Attempted: ocamlPackages.odoc

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/w833rwczf7fd5903qvz5i571n6jklqc8-ocaml4.06.1-odoc-1.2.0/doc to /nix/store/w833rwczf7fd5903qvz5i571n6jklqc8-ocaml4.06.1-odoc-1.2.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/w833rwczf7fd5903qvz5i571n6jklqc8-ocaml4.06.1-odoc-1.2.0
shrinking /nix/store/w833rwczf7fd5903qvz5i571n6jklqc8-ocaml4.06.1-odoc-1.2.0/bin/odoc
shrinking /nix/store/w833rwczf7fd5903qvz5i571n6jklqc8-ocaml4.06.1-odoc-1.2.0/lib/ocaml/4.06.1/site-lib/odoc/odoc.cmxs
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w833rwczf7fd5903qvz5i571n6jklqc8-ocaml4.06.1-odoc-1.2.0/lib  /nix/store/w833rwczf7fd5903qvz5i571n6jklqc8-ocaml4.06.1-odoc-1.2.0/bin
patching script interpreter paths in /nix/store/w833rwczf7fd5903qvz5i571n6jklqc8-ocaml4.06.1-odoc-1.2.0
checking for references to /build in /nix/store/w833rwczf7fd5903qvz5i571n6jklqc8-ocaml4.06.1-odoc-1.2.0...
/nix/store/w833rwczf7fd5903qvz5i571n6jklqc8-ocaml4.06.1-odoc-1.2.0
```
