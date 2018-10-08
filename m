From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.1.0 -> 3.2.1
Date: Mon, 08 Oct 2018 17:28:09 +0000
Message-ID: <48061.c427916378@nixpkgs.nixlore.dev>
In-Reply-To: <48061@nixpkgs.nixlore.dev>
References: <48061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48061#issuecomment-427916378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48061&attempt_id=fb41801f-68c9-46f6-8a59-d8c210e0e717)

Attempted: ocamlPackages.merlin

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/sv63l1miq0d8mf4bb4q11clri1y866xw-merlin-3.2.1/doc to /nix/store/sv63l1miq0d8mf4bb4q11clri1y866xw-merlin-3.2.1/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/sv63l1miq0d8mf4bb4q11clri1y866xw-merlin-3.2.1
shrinking /nix/store/sv63l1miq0d8mf4bb4q11clri1y866xw-merlin-3.2.1/bin/ocamlmerlin-server
shrinking /nix/store/sv63l1miq0d8mf4bb4q11clri1y866xw-merlin-3.2.1/bin/ocamlmerlin
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sv63l1miq0d8mf4bb4q11clri1y866xw-merlin-3.2.1/lib  /nix/store/sv63l1miq0d8mf4bb4q11clri1y866xw-merlin-3.2.1/bin
patching script interpreter paths in /nix/store/sv63l1miq0d8mf4bb4q11clri1y866xw-merlin-3.2.1
checking for references to /build in /nix/store/sv63l1miq0d8mf4bb4q11clri1y866xw-merlin-3.2.1...
/nix/store/sv63l1miq0d8mf4bb4q11clri1y866xw-merlin-3.2.1
```
