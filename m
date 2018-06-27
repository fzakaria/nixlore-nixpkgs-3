From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-top: 1.1.4 -> 1.1.5
Date: Wed, 27 Jun 2018 18:51:25 +0000
Message-ID: <42664.c400791073@nixpkgs.nixlore.dev>
In-Reply-To: <42664@nixpkgs.nixlore.dev>
References: <42664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42664#issuecomment-400791073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42664&attempt_id=eadaea90-0072-487f-86f0-7a055928fed7)

Attempted: ocaml-top

Partial log (click to expand)
```
Processing file ocaml-top.install as ocaml-top.
post-installation fixup
moving /nix/store/z7287ic5aj1q9ympjhnkgj41la50dvyh-ocaml-top-1.1.5/doc to /nix/store/z7287ic5aj1q9ympjhnkgj41la50dvyh-ocaml-top-1.1.5/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/z7287ic5aj1q9ympjhnkgj41la50dvyh-ocaml-top-1.1.5
shrinking /nix/store/z7287ic5aj1q9ympjhnkgj41la50dvyh-ocaml-top-1.1.5/bin/ocaml-top
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7287ic5aj1q9ympjhnkgj41la50dvyh-ocaml-top-1.1.5/lib  /nix/store/z7287ic5aj1q9ympjhnkgj41la50dvyh-ocaml-top-1.1.5/bin
patching script interpreter paths in /nix/store/z7287ic5aj1q9ympjhnkgj41la50dvyh-ocaml-top-1.1.5
checking for references to /build in /nix/store/z7287ic5aj1q9ympjhnkgj41la50dvyh-ocaml-top-1.1.5...
/nix/store/z7287ic5aj1q9ympjhnkgj41la50dvyh-ocaml-top-1.1.5
```
