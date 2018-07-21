From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_blob: 0.2 -> 0.4.0
Date: Sat, 21 Jul 2018 17:00:22 +0000
Message-ID: <43877.c406809822@nixpkgs.nixlore.dev>
In-Reply-To: <43877@nixpkgs.nixlore.dev>
References: <43877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43877#issuecomment-406809822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43877&attempt_id=a7f99811-0ae0-46fc-a1a5-780812d62251)

Attempted: ocamlPackages.ppx_blob

Partial log (click to expand)
```
The full test results are available in `_build/_tests`.
Test Successful in 0.001s. 2 tests run.
installing
Processing file ppx_blob.install as ppx_blob.
post-installation fixup
moving /nix/store/10pq656qhs5spywlw7v15a2iw275x4js-ocaml4.05.0-ppx_blob-0.4.0/doc to /nix/store/10pq656qhs5spywlw7v15a2iw275x4js-ocaml4.05.0-ppx_blob-0.4.0/share/doc
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/10pq656qhs5spywlw7v15a2iw275x4js-ocaml4.05.0-ppx_blob-0.4.0/lib
patching script interpreter paths in /nix/store/10pq656qhs5spywlw7v15a2iw275x4js-ocaml4.05.0-ppx_blob-0.4.0
/nix/store/10pq656qhs5spywlw7v15a2iw275x4js-ocaml4.05.0-ppx_blob-0.4.0
```
