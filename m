From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: 1.7.3 -> 1.8.0
Date: Sat, 21 Apr 2018 11:10:44 +0000
Message-ID: <39223.c383285745@nixpkgs.nixlore.dev>
In-Reply-To: <39223@nixpkgs.nixlore.dev>
References: <39223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39223#issuecomment-383285745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39223&attempt_id=9caf96ac-9fa1-4216-aa0b-e195fbb4f606)

Attempted: ocamlPackages.findlib

Partial log (click to expand)
```
shrinking /nix/store/v941aj2dl7xrli8hkax9rfcq96vgs4n9-ocaml-findlib-1.8.0/bin/ocamlfind
shrinking /nix/store/v941aj2dl7xrli8hkax9rfcq96vgs4n9-ocaml-findlib-1.8.0/lib/ocaml/4.05.0/site-lib/findlib/findlib.cmxs
shrinking /nix/store/v941aj2dl7xrli8hkax9rfcq96vgs4n9-ocaml-findlib-1.8.0/lib/ocaml/4.05.0/site-lib/findlib/findlib_top.cmxs
shrinking /nix/store/v941aj2dl7xrli8hkax9rfcq96vgs4n9-ocaml-findlib-1.8.0/lib/ocaml/4.05.0/site-lib/findlib/findlib_dynload.cmxs
gzipping man pages under /nix/store/v941aj2dl7xrli8hkax9rfcq96vgs4n9-ocaml-findlib-1.8.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v941aj2dl7xrli8hkax9rfcq96vgs4n9-ocaml-findlib-1.8.0/lib  /nix/store/v941aj2dl7xrli8hkax9rfcq96vgs4n9-ocaml-findlib-1.8.0/bin
patching script interpreter paths in /nix/store/v941aj2dl7xrli8hkax9rfcq96vgs4n9-ocaml-findlib-1.8.0
checking for references to /build in /nix/store/v941aj2dl7xrli8hkax9rfcq96vgs4n9-ocaml-findlib-1.8.0...
/nix/store/v941aj2dl7xrli8hkax9rfcq96vgs4n9-ocaml-findlib-1.8.0
```
