From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sequence: 0.10 -> 1.1
Date: Tue, 07 Aug 2018 19:25:25 +0000
Message-ID: <44628.c411172865@nixpkgs.nixlore.dev>
In-Reply-To: <44628@nixpkgs.nixlore.dev>
References: <44628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44628#issuecomment-411172865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44628&attempt_id=6ab13fed-38de-41a8-b9da-05efda3a194c)

Attempted: ocamlPackages.sequence

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-ocaml4.05.0-sequence-1.1.drv-0/source/_build/default/qtest'
running tests
installing
Processing file sequence.install as sequence.
post-installation fixup
moving /nix/store/zg6m3d8xdr2dvqfvv99kdv847sdrkn5n-ocaml4.05.0-sequence-1.1/doc to /nix/store/zg6m3d8xdr2dvqfvv99kdv847sdrkn5n-ocaml4.05.0-sequence-1.1/share/doc
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zg6m3d8xdr2dvqfvv99kdv847sdrkn5n-ocaml4.05.0-sequence-1.1/lib
patching script interpreter paths in /nix/store/zg6m3d8xdr2dvqfvv99kdv847sdrkn5n-ocaml4.05.0-sequence-1.1
/nix/store/zg6m3d8xdr2dvqfvv99kdv847sdrkn5n-ocaml4.05.0-sequence-1.1
```
