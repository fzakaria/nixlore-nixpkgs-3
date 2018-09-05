From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.{tyxml,lwt}: always enable camlp4 support
Date: Wed, 05 Sep 2018 08:30:19 +0000
Message-ID: <46089.c418645513@nixpkgs.nixlore.dev>
In-Reply-To: <46089@nixpkgs.nixlore.dev>
References: <46089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46089#issuecomment-418645513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46089&attempt_id=601df142-5474-4376-9ec6-cf2d6a78a1b3)

Attempted: ocamlPackages_latest.tyxml

The following builds were skipped because they don't evaluate on x86_64-darwin: ocamlPackages_latest.lwt

Partial log (click to expand)
```
Installed /nix/store/0cmhc62lv9mjvm985d5d49yxz48yxgwa-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/svg_f.cmx
Installed /nix/store/0cmhc62lv9mjvm985d5d49yxz48yxgwa-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/xml_print.cmx
Installed /nix/store/0cmhc62lv9mjvm985d5d49yxz48yxgwa-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/xml_wrap.cmx
Installed /nix/store/0cmhc62lv9mjvm985d5d49yxz48yxgwa-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/xml_iter.cmx
Installed /nix/store/0cmhc62lv9mjvm985d5d49yxz48yxgwa-ocaml4.07.0-tyxml-4.2.0/lib/ocaml/4.07.0/site-lib/tyxml/META
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0cmhc62lv9mjvm985d5d49yxz48yxgwa-ocaml4.07.0-tyxml-4.2.0/lib  /nix/store/0cmhc62lv9mjvm985d5d49yxz48yxgwa-ocaml4.07.0-tyxml-4.2.0/bin
patching script interpreter paths in /nix/store/0cmhc62lv9mjvm985d5d49yxz48yxgwa-ocaml4.07.0-tyxml-4.2.0
/nix/store/0cmhc62lv9mjvm985d5d49yxz48yxgwa-ocaml4.07.0-tyxml-4.2.0
```
