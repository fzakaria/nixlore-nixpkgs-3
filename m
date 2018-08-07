From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sequence: 0.10 -> 1.1
Date: Tue, 07 Aug 2018 19:09:54 +0000
Message-ID: <44628.c411168440@nixpkgs.nixlore.dev>
In-Reply-To: <44628@nixpkgs.nixlore.dev>
References: <44628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44628#issuecomment-411168440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44628&attempt_id=8d39f8c9-66a6-4218-8bd7-ee06f8121970)

Attempted: ocamlPackages.sequence

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/ba4kqp53kynfdvvlmgjisf2daad88mfw-ocaml4.06.1-sequence-1.1/doc to /nix/store/ba4kqp53kynfdvvlmgjisf2daad88mfw-ocaml4.06.1-sequence-1.1/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/ba4kqp53kynfdvvlmgjisf2daad88mfw-ocaml4.06.1-sequence-1.1
shrinking /nix/store/ba4kqp53kynfdvvlmgjisf2daad88mfw-ocaml4.06.1-sequence-1.1/lib/ocaml/4.06.1/site-lib/sequence/sequence.cmxs
shrinking /nix/store/ba4kqp53kynfdvvlmgjisf2daad88mfw-ocaml4.06.1-sequence-1.1/lib/ocaml/4.06.1/site-lib/sequence/bigarray/sequence_bigarray.cmxs
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ba4kqp53kynfdvvlmgjisf2daad88mfw-ocaml4.06.1-sequence-1.1/lib
patching script interpreter paths in /nix/store/ba4kqp53kynfdvvlmgjisf2daad88mfw-ocaml4.06.1-sequence-1.1
checking for references to /build in /nix/store/ba4kqp53kynfdvvlmgjisf2daad88mfw-ocaml4.06.1-sequence-1.1...
/nix/store/ba4kqp53kynfdvvlmgjisf2daad88mfw-ocaml4.06.1-sequence-1.1
```
