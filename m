From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opam-file-format: init at 2.0.0-rc2
Date: Mon, 28 May 2018 06:07:01 +0000
Message-ID: <41164.c392428371@nixpkgs.nixlore.dev>
In-Reply-To: <41164@nixpkgs.nixlore.dev>
References: <41164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41164#issuecomment-392428371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41164&attempt_id=f6f3ec4c-1845-4c8b-8605-025c5622d7a2)

Attempted: ocamlPackages.opam-file-format

Partial log (click to expand)
```
    src/META \
  /nix/store/8rwpybdipwrm8i1fxvsz44znnm4p69kk-ocaml4.06.1-opam-file-format-2.0.0-rc2/lib/ocaml/4.06.1/site-lib//opam-file-format/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8rwpybdipwrm8i1fxvsz44znnm4p69kk-ocaml4.06.1-opam-file-format-2.0.0-rc2
shrinking /nix/store/8rwpybdipwrm8i1fxvsz44znnm4p69kk-ocaml4.06.1-opam-file-format-2.0.0-rc2/lib/ocaml/4.06.1/site-lib/opam-file-format/opam-file-format.cmxs
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8rwpybdipwrm8i1fxvsz44znnm4p69kk-ocaml4.06.1-opam-file-format-2.0.0-rc2/lib
patching script interpreter paths in /nix/store/8rwpybdipwrm8i1fxvsz44znnm4p69kk-ocaml4.06.1-opam-file-format-2.0.0-rc2
checking for references to /build in /nix/store/8rwpybdipwrm8i1fxvsz44znnm4p69kk-ocaml4.06.1-opam-file-format-2.0.0-rc2...
/nix/store/8rwpybdipwrm8i1fxvsz44znnm4p69kk-ocaml4.06.1-opam-file-format-2.0.0-rc2
```
