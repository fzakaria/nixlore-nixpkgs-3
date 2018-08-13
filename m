From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlModules.wasm: add wasm binary
Date: Mon, 13 Aug 2018 15:34:48 +0000
Message-ID: <44963.c412560905@nixpkgs.nixlore.dev>
In-Reply-To: <44963@nixpkgs.nixlore.dev>
References: <44963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44963#issuecomment-412560905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44963&attempt_id=44e89945-ab24-4983-9d9c-974df3350a04)

Attempted: ocamlPackages.wasm

Partial log (click to expand)
```
Installed /nix/store/f684l9h9d8qq1810yp61c0ndp1lrjd43-ocaml4.05.0-wasm-1.0/lib/ocaml/4.05.0/site-lib/wasm/wasm.cmt
Installed /nix/store/f684l9h9d8qq1810yp61c0ndp1lrjd43-ocaml4.05.0-wasm-1.0/lib/ocaml/4.05.0/site-lib/wasm/wasm.o
Installed /nix/store/f684l9h9d8qq1810yp61c0ndp1lrjd43-ocaml4.05.0-wasm-1.0/lib/ocaml/4.05.0/site-lib/wasm/META
rm wasm.mlpack _tags
make: Leaving directory '/private/tmp/nix-build-ocaml4.05.0-wasm-1.0.drv-0/source/interpreter'
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f684l9h9d8qq1810yp61c0ndp1lrjd43-ocaml4.05.0-wasm-1.0/lib  /nix/store/f684l9h9d8qq1810yp61c0ndp1lrjd43-ocaml4.05.0-wasm-1.0/bin
patching script interpreter paths in /nix/store/f684l9h9d8qq1810yp61c0ndp1lrjd43-ocaml4.05.0-wasm-1.0
/nix/store/f684l9h9d8qq1810yp61c0ndp1lrjd43-ocaml4.05.0-wasm-1.0
```
