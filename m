From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.{tyxml,lwt}: always enable camlp4 support
Date: Wed, 05 Sep 2018 08:38:24 +0000
Message-ID: <46089.c418647968@nixpkgs.nixlore.dev>
In-Reply-To: <46089@nixpkgs.nixlore.dev>
References: <46089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46089#issuecomment-418647968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46089&attempt_id=0e51945d-dde4-4d9f-8af4-e34d596a10e9)

Attempted: ocamlPackages_latest.tyxml

The following builds were skipped because they don't evaluate on x86_64-linux: ocamlPackages_latest.lwt

Partial log (click to expand)
```
shrinking /nix/store/7mz520k2axrkppdn7np65ap4gr4fn2x3-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/tyxml_top.cmxs
shrinking /nix/store/7mz520k2axrkppdn7np65ap4gr4fn2x3-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/ppx_tyxml.cmxs
shrinking /nix/store/7mz520k2axrkppdn7np65ap4gr4fn2x3-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/pa_tyxml.cmxs
shrinking /nix/store/7mz520k2axrkppdn7np65ap4gr4fn2x3-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/tyxml_tools.cmxs
shrinking /nix/store/7mz520k2axrkppdn7np65ap4gr4fn2x3-ocaml4.07.0-tyxml-4.2.0/bin/ppx_tyxml_standalone
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7mz520k2axrkppdn7np65ap4gr4fn2x3-ocaml4.07.0-tyxml-4.2.0/lib  /nix/store/7mz520k2axrkppdn7np65ap4gr4fn2x3-ocaml4.07.0-tyxml-4.2.0/bin
patching script interpreter paths in /nix/store/7mz520k2axrkppdn7np65ap4gr4fn2x3-ocaml4.07.0-tyxml-4.2.0
checking for references to /build in /nix/store/7mz520k2axrkppdn7np65ap4gr4fn2x3-ocaml4.07.0-tyxml-4.2.0...
/nix/store/7mz520k2axrkppdn7np65ap4gr4fn2x3-ocaml4.07.0-tyxml-4.2.0
```
