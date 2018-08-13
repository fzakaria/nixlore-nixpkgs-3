From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlModules.wasm: add wasm binary
Date: Mon, 13 Aug 2018 15:34:41 +0000
Message-ID: <44963.c412560870@nixpkgs.nixlore.dev>
In-Reply-To: <44963@nixpkgs.nixlore.dev>
References: <44963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44963#issuecomment-412560870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44963&attempt_id=2794f4cc-f8fd-484f-b2bd-684ac471cf77)

Attempted: ocamlPackages.wasm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/q3xsi89sklmkn7dzhl8ms5dq3ylf0nrl-ocaml4.06.1-wasm-1.0
shrinking /nix/store/q3xsi89sklmkn7dzhl8ms5dq3ylf0nrl-ocaml4.06.1-wasm-1.0/bin/wasm
shrinking /nix/store/q3xsi89sklmkn7dzhl8ms5dq3ylf0nrl-ocaml4.06.1-wasm-1.0/lib/ocaml/4.06.1/site-lib/wasm/wasm.o
wrong ELF type
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q3xsi89sklmkn7dzhl8ms5dq3ylf0nrl-ocaml4.06.1-wasm-1.0/lib  /nix/store/q3xsi89sklmkn7dzhl8ms5dq3ylf0nrl-ocaml4.06.1-wasm-1.0/bin
patching script interpreter paths in /nix/store/q3xsi89sklmkn7dzhl8ms5dq3ylf0nrl-ocaml4.06.1-wasm-1.0
checking for references to /build in /nix/store/q3xsi89sklmkn7dzhl8ms5dq3ylf0nrl-ocaml4.06.1-wasm-1.0...
wrong ELF type
/nix/store/q3xsi89sklmkn7dzhl8ms5dq3ylf0nrl-ocaml4.06.1-wasm-1.0
```
