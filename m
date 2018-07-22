From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: bigstringaf init; angstrom update; httpaf init
Date: Sun, 22 Jul 2018 07:25:52 +0000
Message-ID: <43958.c406846916@nixpkgs.nixlore.dev>
In-Reply-To: <43958@nixpkgs.nixlore.dev>
References: <43958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43958#issuecomment-406846916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43958&attempt_id=1a5127df-db51-41ff-807f-ab55a5630c6d)

Attempted: ocamlPackages.httpaf

Partial log (click to expand)
```
The full test results are available in `_build/_tests`.
Test Successful in 0.001s. 6 tests run.
installing
Processing file httpaf.install as httpaf.
post-installation fixup
moving /nix/store/2gbrpws5yv20zayh2hp8d06f8jfbik7y-ocaml4.05.0-httpaf-0.4.1/doc to /nix/store/2gbrpws5yv20zayh2hp8d06f8jfbik7y-ocaml4.05.0-httpaf-0.4.1/share/doc
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2gbrpws5yv20zayh2hp8d06f8jfbik7y-ocaml4.05.0-httpaf-0.4.1/lib
patching script interpreter paths in /nix/store/2gbrpws5yv20zayh2hp8d06f8jfbik7y-ocaml4.05.0-httpaf-0.4.1
/nix/store/2gbrpws5yv20zayh2hp8d06f8jfbik7y-ocaml4.05.0-httpaf-0.4.1
```
