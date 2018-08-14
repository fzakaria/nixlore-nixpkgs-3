From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.javalib: 2.3.4 -> 2.3.5
Date: Tue, 14 Aug 2018 08:50:51 +0000
Message-ID: <45016.c412801456@nixpkgs.nixlore.dev>
In-Reply-To: <45016@nixpkgs.nixlore.dev>
References: <45016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45016#issuecomment-412801456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45016&attempt_id=312c8690-ff28-41e1-9945-46e44c90bffd)

Attempted: ocamlPackages.sawja

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/004f9vj6pswamg4qbn20bvk5k13wh7iq-ocaml4.05.0-sawja-1.5.3
shrinking /nix/store/004f9vj6pswamg4qbn20bvk5k13wh7iq-ocaml4.05.0-sawja-1.5.3/lib/ocaml/4.05.0/site-lib/sawja/sawja_pack.o
wrong ELF type
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/004f9vj6pswamg4qbn20bvk5k13wh7iq-ocaml4.05.0-sawja-1.5.3/lib
patching script interpreter paths in /nix/store/004f9vj6pswamg4qbn20bvk5k13wh7iq-ocaml4.05.0-sawja-1.5.3
checking for references to /build in /nix/store/004f9vj6pswamg4qbn20bvk5k13wh7iq-ocaml4.05.0-sawja-1.5.3...
wrong ELF type
/nix/store/004f9vj6pswamg4qbn20bvk5k13wh7iq-ocaml4.05.0-sawja-1.5.3
```
