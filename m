From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opti: init at 1.0.3
Date: Sun, 25 Nov 2018 17:34:09 +0000
Message-ID: <51033.c441457534@nixpkgs.nixlore.dev>
In-Reply-To: <51033@nixpkgs.nixlore.dev>
References: <51033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51033#issuecomment-441457534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51033&attempt_id=1300ba3a-af02-488c-90c6-75c16d75af36)

Attempted: ocamlPackages.opti

Partial log (click to expand)
```
Processing file opti.install as opti.
post-installation fixup
moving /nix/store/fdapd4i3fcjjdhx8s0wbbjk9rv4xqpqx-ocaml4.06.1-opti-1.0.3/doc to /nix/store/fdapd4i3fcjjdhx8s0wbbjk9rv4xqpqx-ocaml4.06.1-opti-1.0.3/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/fdapd4i3fcjjdhx8s0wbbjk9rv4xqpqx-ocaml4.06.1-opti-1.0.3
shrinking /nix/store/fdapd4i3fcjjdhx8s0wbbjk9rv4xqpqx-ocaml4.06.1-opti-1.0.3/bin/opti
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fdapd4i3fcjjdhx8s0wbbjk9rv4xqpqx-ocaml4.06.1-opti-1.0.3/lib  /nix/store/fdapd4i3fcjjdhx8s0wbbjk9rv4xqpqx-ocaml4.06.1-opti-1.0.3/bin
patching script interpreter paths in /nix/store/fdapd4i3fcjjdhx8s0wbbjk9rv4xqpqx-ocaml4.06.1-opti-1.0.3
checking for references to /build in /nix/store/fdapd4i3fcjjdhx8s0wbbjk9rv4xqpqx-ocaml4.06.1-opti-1.0.3...
/nix/store/fdapd4i3fcjjdhx8s0wbbjk9rv4xqpqx-ocaml4.06.1-opti-1.0.3
```
