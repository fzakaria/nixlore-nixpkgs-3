From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.piqi{,-ocaml}: fix build with OCaml 4.06
Date: Thu, 23 Aug 2018 20:49:35 +0000
Message-ID: <45481.c415566400@nixpkgs.nixlore.dev>
In-Reply-To: <45481@nixpkgs.nixlore.dev>
References: <45481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45481#issuecomment-415566400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45481&attempt_id=0e566f6f-a291-4477-af80-5cbb3b2409e8)

Attempted: ocamlPackages.piqi, ocamlPackages.piqi-ocaml

Partial log (click to expand)
```
Installation successful.
make[1]: Leaving directory '/private/tmp/nix-build-piqi-ocaml-0.7.5.drv-0/piqi-ocaml-0.7.5/piqirun'
install -d /nix/store/gsb75yirk81w5ldmjhkc2dhc35p8whjd-piqi-ocaml-0.7.5/bin
install piqic-ocaml/piqic-ocaml /nix/store/gsb75yirk81w5ldmjhkc2dhc35p8whjd-piqi-ocaml-0.7.5/bin
post-installation fixup
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/gsb75yirk81w5ldmjhkc2dhc35p8whjd-piqi-ocaml-0.7.5/lib  /nix/store/gsb75yirk81w5ldmjhkc2dhc35p8whjd-piqi-ocaml-0.7.5/bin
patching script interpreter paths in /nix/store/gsb75yirk81w5ldmjhkc2dhc35p8whjd-piqi-ocaml-0.7.5
/nix/store/r3bcfynpp5fggb6szj546kqg180saqdb-piqi-0.6.13
/nix/store/gsb75yirk81w5ldmjhkc2dhc35p8whjd-piqi-ocaml-0.7.5
```
