From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.{tyxml,lwt}: always enable camlp4 support
Date: Wed, 05 Sep 2018 08:48:25 +0000
Message-ID: <46089.c418650925@nixpkgs.nixlore.dev>
In-Reply-To: <46089@nixpkgs.nixlore.dev>
References: <46089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46089#issuecomment-418650925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46089&attempt_id=87910003-d11b-4f9d-b13a-8dd5f1bf12af)

Attempted: ocamlPackages_latest.tyxml

The following builds were skipped because they don't evaluate on aarch64-linux: ocamlPackages_latest.lwt

Partial log (click to expand)
```
shrinking /nix/store/fwb7kcq77r3b5kadx2ws3nxfdq92ww5x-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/ppx_tyxml.cmxs
shrinking /nix/store/fwb7kcq77r3b5kadx2ws3nxfdq92ww5x-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/pa_tyxml.cmxs
shrinking /nix/store/fwb7kcq77r3b5kadx2ws3nxfdq92ww5x-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/tyxml_tools.cmxs
shrinking /nix/store/fwb7kcq77r3b5kadx2ws3nxfdq92ww5x-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/tyxml_top.cmxs
shrinking /nix/store/fwb7kcq77r3b5kadx2ws3nxfdq92ww5x-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/tyxml.cmxs
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwb7kcq77r3b5kadx2ws3nxfdq92ww5x-ocaml4.07.0-tyxml-4.2.0/lib  /nix/store/fwb7kcq77r3b5kadx2ws3nxfdq92ww5x-ocaml4.07.0-tyxml-4.2.0/bin
patching script interpreter paths in /nix/store/fwb7kcq77r3b5kadx2ws3nxfdq92ww5x-ocaml4.07.0-tyxml-4.2.0
checking for references to /build in /nix/store/fwb7kcq77r3b5kadx2ws3nxfdq92ww5x-ocaml4.07.0-tyxml-4.2.0...
/nix/store/fwb7kcq77r3b5kadx2ws3nxfdq92ww5x-ocaml4.07.0-tyxml-4.2.0
```
