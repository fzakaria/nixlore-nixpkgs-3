From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlModules.wasm: add wasm binary
Date: Mon, 13 Aug 2018 15:34:14 +0000
Message-ID: <44963.c412560721@nixpkgs.nixlore.dev>
In-Reply-To: <44963@nixpkgs.nixlore.dev>
References: <44963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44963#issuecomment-412560721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44963&attempt_id=455da3ac-e8e7-426b-a68f-580c36335f1c)

Attempted: ocamlPackages.wasm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gm2g9lynd1g91laq988jvrdwfar34n6m-ocaml4.05.0-wasm-1.0
shrinking /nix/store/gm2g9lynd1g91laq988jvrdwfar34n6m-ocaml4.05.0-wasm-1.0/lib/ocaml/4.05.0/site-lib/wasm/wasm.o
wrong ELF type
shrinking /nix/store/gm2g9lynd1g91laq988jvrdwfar34n6m-ocaml4.05.0-wasm-1.0/bin/wasm
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gm2g9lynd1g91laq988jvrdwfar34n6m-ocaml4.05.0-wasm-1.0/lib  /nix/store/gm2g9lynd1g91laq988jvrdwfar34n6m-ocaml4.05.0-wasm-1.0/bin
patching script interpreter paths in /nix/store/gm2g9lynd1g91laq988jvrdwfar34n6m-ocaml4.05.0-wasm-1.0
checking for references to /build in /nix/store/gm2g9lynd1g91laq988jvrdwfar34n6m-ocaml4.05.0-wasm-1.0...
wrong ELF type
/nix/store/gm2g9lynd1g91laq988jvrdwfar34n6m-ocaml4.05.0-wasm-1.0
```
