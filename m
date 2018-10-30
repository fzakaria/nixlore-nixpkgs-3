From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odoc: 1.2.0 -> 1.3.0
Date: Tue, 30 Oct 2018 20:37:03 +0000
Message-ID: <49466.c434460301@nixpkgs.nixlore.dev>
In-Reply-To: <49466@nixpkgs.nixlore.dev>
References: <49466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49466#issuecomment-434460301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49466&attempt_id=b9afbc43-f495-4206-b1a4-e532204bc422)

Attempted: ocamlPackages.odoc

Partial log (click to expand)
```
build flags: SHELL=/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash
dune build
installing
Processing file odoc.install as odoc.
post-installation fixup
moving /nix/store/0a2171fnbf69mdi0iac2hxxk99fdhb4v-ocaml4.06.1-odoc-1.3.0/doc to /nix/store/0a2171fnbf69mdi0iac2hxxk99fdhb4v-ocaml4.06.1-odoc-1.3.0/share/doc
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0a2171fnbf69mdi0iac2hxxk99fdhb4v-ocaml4.06.1-odoc-1.3.0/lib  /nix/store/0a2171fnbf69mdi0iac2hxxk99fdhb4v-ocaml4.06.1-odoc-1.3.0/bin
patching script interpreter paths in /nix/store/0a2171fnbf69mdi0iac2hxxk99fdhb4v-ocaml4.06.1-odoc-1.3.0
/nix/store/0a2171fnbf69mdi0iac2hxxk99fdhb4v-ocaml4.06.1-odoc-1.3.0
```
