From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.csv: 2.0 -> 2.1
Date: Wed, 08 Aug 2018 22:27:53 +0000
Message-ID: <44735.c411573511@nixpkgs.nixlore.dev>
In-Reply-To: <44735@nixpkgs.nixlore.dev>
References: <44735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44735#issuecomment-411573511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44735&attempt_id=d0afbf2d-9bfc-4d44-9a0e-c7f97b6ad636)

Attempted: ocamlPackages.csv

The following builds were skipped because they don't evaluate on x86_64-darwin: virt-top

Partial log (click to expand)
```
no configure script, doing nothing
building
installing
Processing file csv.install as csv.
post-installation fixup
moving /nix/store/43x9vji0vddafp23mv1nmpv7jf3vqp8y-ocaml4.05.0-csv-2.1/doc to /nix/store/43x9vji0vddafp23mv1nmpv7jf3vqp8y-ocaml4.05.0-csv-2.1/share/doc
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/43x9vji0vddafp23mv1nmpv7jf3vqp8y-ocaml4.05.0-csv-2.1/lib  /nix/store/43x9vji0vddafp23mv1nmpv7jf3vqp8y-ocaml4.05.0-csv-2.1/bin
patching script interpreter paths in /nix/store/43x9vji0vddafp23mv1nmpv7jf3vqp8y-ocaml4.05.0-csv-2.1
/nix/store/43x9vji0vddafp23mv1nmpv7jf3vqp8y-ocaml4.05.0-csv-2.1
```
