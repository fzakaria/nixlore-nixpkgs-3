From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sequence: 0.10 -> 1.1
Date: Tue, 07 Aug 2018 19:09:46 +0000
Message-ID: <44628.c411168388@nixpkgs.nixlore.dev>
In-Reply-To: <44628@nixpkgs.nixlore.dev>
References: <44628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44628#issuecomment-411168388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44628&attempt_id=eecbe2cc-622f-4b57-addd-91560328dff9)

Attempted: ocamlPackages.sequence

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/vl75kdbp1x99k4jz4kn1ivfxdyi8caik-ocaml4.05.0-sequence-1.1/doc to /nix/store/vl75kdbp1x99k4jz4kn1ivfxdyi8caik-ocaml4.05.0-sequence-1.1/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/vl75kdbp1x99k4jz4kn1ivfxdyi8caik-ocaml4.05.0-sequence-1.1
shrinking /nix/store/vl75kdbp1x99k4jz4kn1ivfxdyi8caik-ocaml4.05.0-sequence-1.1/lib/ocaml/4.05.0/site-lib/sequence/sequence.cmxs
shrinking /nix/store/vl75kdbp1x99k4jz4kn1ivfxdyi8caik-ocaml4.05.0-sequence-1.1/lib/ocaml/4.05.0/site-lib/sequence/bigarray/sequence_bigarray.cmxs
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vl75kdbp1x99k4jz4kn1ivfxdyi8caik-ocaml4.05.0-sequence-1.1/lib
patching script interpreter paths in /nix/store/vl75kdbp1x99k4jz4kn1ivfxdyi8caik-ocaml4.05.0-sequence-1.1
checking for references to /build in /nix/store/vl75kdbp1x99k4jz4kn1ivfxdyi8caik-ocaml4.05.0-sequence-1.1...
/nix/store/vl75kdbp1x99k4jz4kn1ivfxdyi8caik-ocaml4.05.0-sequence-1.1
```
