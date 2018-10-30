From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odoc: 1.2.0 -> 1.3.0
Date: Tue, 30 Oct 2018 20:36:19 +0000
Message-ID: <49466.c434460028@nixpkgs.nixlore.dev>
In-Reply-To: <49466@nixpkgs.nixlore.dev>
References: <49466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49466#issuecomment-434460028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49466&attempt_id=6bdfc4a0-9371-4ee6-9dcf-cb36c31fab4e)

Attempted: ocamlPackages.odoc

Partial log (click to expand)
```
Processing file odoc.install as odoc.
post-installation fixup
moving /nix/store/2h8ishhfb8q9i64djhq23605gaqsvszk-ocaml4.06.1-odoc-1.3.0/doc to /nix/store/2h8ishhfb8q9i64djhq23605gaqsvszk-ocaml4.06.1-odoc-1.3.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/2h8ishhfb8q9i64djhq23605gaqsvszk-ocaml4.06.1-odoc-1.3.0
shrinking /nix/store/2h8ishhfb8q9i64djhq23605gaqsvszk-ocaml4.06.1-odoc-1.3.0/bin/odoc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2h8ishhfb8q9i64djhq23605gaqsvszk-ocaml4.06.1-odoc-1.3.0/lib  /nix/store/2h8ishhfb8q9i64djhq23605gaqsvszk-ocaml4.06.1-odoc-1.3.0/bin
patching script interpreter paths in /nix/store/2h8ishhfb8q9i64djhq23605gaqsvszk-ocaml4.06.1-odoc-1.3.0
checking for references to /build in /nix/store/2h8ishhfb8q9i64djhq23605gaqsvszk-ocaml4.06.1-odoc-1.3.0...
/nix/store/2h8ishhfb8q9i64djhq23605gaqsvszk-ocaml4.06.1-odoc-1.3.0
```
