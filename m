From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lambdaTerm: 1.12.0 -> 1.13
Date: Tue, 31 Jul 2018 21:19:23 +0000
Message-ID: <44271.c409371442@nixpkgs.nixlore.dev>
In-Reply-To: <44271@nixpkgs.nixlore.dev>
References: <44271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44271#issuecomment-409371442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44271&attempt_id=7f468557-8549-400d-9bad-5a73429b047c)

Attempted: ocamlPackages.lambdaTerm

Partial log (click to expand)
```
installing
Processing file lambda-term.install as lambda-term.
post-installation fixup
moving /nix/store/widmpkr1zddvkdzmka5v7vsrx7gn6nkb-ocaml4.05.0-lambda-term-1.13/man to /nix/store/widmpkr1zddvkdzmka5v7vsrx7gn6nkb-ocaml4.05.0-lambda-term-1.13/share/man
moving /nix/store/widmpkr1zddvkdzmka5v7vsrx7gn6nkb-ocaml4.05.0-lambda-term-1.13/doc to /nix/store/widmpkr1zddvkdzmka5v7vsrx7gn6nkb-ocaml4.05.0-lambda-term-1.13/share/doc
gzipping man pages under /nix/store/widmpkr1zddvkdzmka5v7vsrx7gn6nkb-ocaml4.05.0-lambda-term-1.13/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/widmpkr1zddvkdzmka5v7vsrx7gn6nkb-ocaml4.05.0-lambda-term-1.13/lib  /nix/store/widmpkr1zddvkdzmka5v7vsrx7gn6nkb-ocaml4.05.0-lambda-term-1.13/bin
patching script interpreter paths in /nix/store/widmpkr1zddvkdzmka5v7vsrx7gn6nkb-ocaml4.05.0-lambda-term-1.13
/nix/store/widmpkr1zddvkdzmka5v7vsrx7gn6nkb-ocaml4.05.0-lambda-term-1.13
```
