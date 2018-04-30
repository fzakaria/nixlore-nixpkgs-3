From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: default to 4.06 on aarch64 (since 4.05 is broken there)
Date: Mon, 30 Apr 2018 07:16:39 +0000
Message-ID: <39706.c385326884@nixpkgs.nixlore.dev>
In-Reply-To: <39706@nixpkgs.nixlore.dev>
References: <39706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39706#issuecomment-385326884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39706&attempt_id=88889c0a-8c33-4bfb-9329-94314ecafdcb)

Attempted: ocaml

Partial log (click to expand)
```
shrinking /nix/store/l3mw3nn8hjlbkq77rp3bc59a0i1rj1gh-ocaml-4.06.1/bin/ocamlyacc
shrinking /nix/store/l3mw3nn8hjlbkq77rp3bc59a0i1rj1gh-ocaml-4.06.1/bin/ocamlrun
gzipping man pages under /nix/store/l3mw3nn8hjlbkq77rp3bc59a0i1rj1gh-ocaml-4.06.1/share/man/
patching script interpreter paths in /nix/store/l3mw3nn8hjlbkq77rp3bc59a0i1rj1gh-ocaml-4.06.1
checking for references to /build in /nix/store/l3mw3nn8hjlbkq77rp3bc59a0i1rj1gh-ocaml-4.06.1...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/l3mw3nn8hjlbkq77rp3bc59a0i1rj1gh-ocaml-4.06.1
```
