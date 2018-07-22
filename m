From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: bigstringaf init; angstrom update; httpaf init
Date: Sun, 22 Jul 2018 07:25:57 +0000
Message-ID: <43958.c406846923@nixpkgs.nixlore.dev>
In-Reply-To: <43958@nixpkgs.nixlore.dev>
References: <43958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43958#issuecomment-406846923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43958&attempt_id=7869d95c-c7e8-4e14-97ff-84a864cf2715)

Attempted: ocamlPackages.httpaf

Partial log (click to expand)
```
Processing file httpaf.install as httpaf.
post-installation fixup
moving /nix/store/npfn1z0f8jkns5hcaszd7l96h62lzgyd-ocaml4.05.0-httpaf-0.4.1/doc to /nix/store/npfn1z0f8jkns5hcaszd7l96h62lzgyd-ocaml4.05.0-httpaf-0.4.1/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/npfn1z0f8jkns5hcaszd7l96h62lzgyd-ocaml4.05.0-httpaf-0.4.1
shrinking /nix/store/npfn1z0f8jkns5hcaszd7l96h62lzgyd-ocaml4.05.0-httpaf-0.4.1/lib/ocaml/4.05.0/site-lib/httpaf/httpaf.cmxs
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/npfn1z0f8jkns5hcaszd7l96h62lzgyd-ocaml4.05.0-httpaf-0.4.1/lib
patching script interpreter paths in /nix/store/npfn1z0f8jkns5hcaszd7l96h62lzgyd-ocaml4.05.0-httpaf-0.4.1
checking for references to /build in /nix/store/npfn1z0f8jkns5hcaszd7l96h62lzgyd-ocaml4.05.0-httpaf-0.4.1...
/nix/store/npfn1z0f8jkns5hcaszd7l96h62lzgyd-ocaml4.05.0-httpaf-0.4.1
```
