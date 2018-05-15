From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocurl: 0.8.0 -> 0.8.1
Date: Tue, 15 May 2018 16:57:20 +0000
Message-ID: <40475.c389238901@nixpkgs.nixlore.dev>
In-Reply-To: <40475@nixpkgs.nixlore.dev>
References: <40475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40475#issuecomment-389238901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40475&attempt_id=4721d5f1-3594-4687-807b-66dde6070c9a)

Attempted: libbap

Partial log (click to expand)
```
shrinking /nix/store/z2prgfhph1hy74aql0bxf9ac4pikggcd-ocaml-oasis-0.4.10/lib/ocaml/4.06.1/site-lib/oasis/dynrun.cmxs
shrinking /nix/store/z2prgfhph1hy74aql0bxf9ac4pikggcd-ocaml-oasis-0.4.10/lib/ocaml/4.06.1/site-lib/oasis/oasis.cmxs
shrinking /nix/store/z2prgfhph1hy74aql0bxf9ac4pikggcd-ocaml-oasis-0.4.10/lib/ocaml/4.06.1/site-lib/plugin-loader/plugin-loader.cmxs
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2prgfhph1hy74aql0bxf9ac4pikggcd-ocaml-oasis-0.4.10/lib  /nix/store/z2prgfhph1hy74aql0bxf9ac4pikggcd-ocaml-oasis-0.4.10/bin
patching script interpreter paths in /nix/store/z2prgfhph1hy74aql0bxf9ac4pikggcd-ocaml-oasis-0.4.10
checking for references to /build in /nix/store/z2prgfhph1hy74aql0bxf9ac4pikggcd-ocaml-oasis-0.4.10...
cannot build derivation '/nix/store/r68q074crs4ag7y9sxxccxi6zrd9zzd1-ocaml-bap-1.4.0.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/wm878ffpl2wqwkipr5yy8mb6j2p7s39x-libbap-master-2018-03-01.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wm878ffpl2wqwkipr5yy8mb6j2p7s39x-libbap-master-2018-03-01.drv' failed
```
