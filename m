From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odoc: fix resolution of odoc.css
Date: Fri, 28 Sep 2018 09:23:29 +0000
Message-ID: <47458.c425377120@nixpkgs.nixlore.dev>
In-Reply-To: <47458@nixpkgs.nixlore.dev>
References: <47458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47458#issuecomment-425377120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47458&attempt_id=94ee05a6-bf4a-4081-ab64-9c7236dc286f)

Attempted: ocamlPackages.odoc

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/50qsgdvj60yabjzd25gp1x7zh80gnx57-ocaml4.06.1-odoc-1.2.0/doc to /nix/store/50qsgdvj60yabjzd25gp1x7zh80gnx57-ocaml4.06.1-odoc-1.2.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/50qsgdvj60yabjzd25gp1x7zh80gnx57-ocaml4.06.1-odoc-1.2.0
shrinking /nix/store/50qsgdvj60yabjzd25gp1x7zh80gnx57-ocaml4.06.1-odoc-1.2.0/lib/ocaml/4.06.1/site-lib/odoc/odoc.cmxs
shrinking /nix/store/50qsgdvj60yabjzd25gp1x7zh80gnx57-ocaml4.06.1-odoc-1.2.0/bin/odoc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/50qsgdvj60yabjzd25gp1x7zh80gnx57-ocaml4.06.1-odoc-1.2.0/lib  /nix/store/50qsgdvj60yabjzd25gp1x7zh80gnx57-ocaml4.06.1-odoc-1.2.0/bin
patching script interpreter paths in /nix/store/50qsgdvj60yabjzd25gp1x7zh80gnx57-ocaml4.06.1-odoc-1.2.0
checking for references to /build in /nix/store/50qsgdvj60yabjzd25gp1x7zh80gnx57-ocaml4.06.1-odoc-1.2.0...
/nix/store/50qsgdvj60yabjzd25gp1x7zh80gnx57-ocaml4.06.1-odoc-1.2.0
```
