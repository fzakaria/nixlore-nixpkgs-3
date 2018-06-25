From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.re: 1.7.1 -> 1.7.3
Date: Mon, 25 Jun 2018 10:31:00 +0000
Message-ID: <42551.c399906491@nixpkgs.nixlore.dev>
In-Reply-To: <42551@nixpkgs.nixlore.dev>
References: <42551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42551#issuecomment-399906491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42551&attempt_id=bc43734c-1393-4d16-8fce-734950d23e43)

Attempted: ocamlPackages.re, ocamlPackages.bap, libbap

Partial log (click to expand)
```
Installed /nix/store/zjcfkbnh4kpm794wpc5llg4dmhsnjsgs-utop-1.19.3/lib/ocaml/4.05.0/site-lib/utop/uTop_camlp4.cmti
Installed /nix/store/zjcfkbnh4kpm794wpc5llg4dmhsnjsgs-utop-1.19.3/lib/ocaml/4.05.0/site-lib/utop/uTop_camlp4.cmt
Installed /nix/store/zjcfkbnh4kpm794wpc5llg4dmhsnjsgs-utop-1.19.3/lib/ocaml/4.05.0/site-lib/utop/uTop_camlp4.annot
Installed /nix/store/zjcfkbnh4kpm794wpc5llg4dmhsnjsgs-utop-1.19.3/lib/ocaml/4.05.0/site-lib/utop/META
post-installation fixup
gzipping man pages under /nix/store/zjcfkbnh4kpm794wpc5llg4dmhsnjsgs-utop-1.19.3/share/man/
patching script interpreter paths in /nix/store/zjcfkbnh4kpm794wpc5llg4dmhsnjsgs-utop-1.19.3
cannot build derivation '/nix/store/2jhfcyp5jjxzbhswwbwk48v8gdd9hab5-ocaml4.05.0-bap-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4v127vklshm3nxxawpnyba6xbf99h4dm-libbap-master-2018-03-01.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2jhfcyp5jjxzbhswwbwk48v8gdd9hab5-ocaml4.05.0-bap-1.4.0.drv', '/nix/store/4v127vklshm3nxxawpnyba6xbf99h4dm-libbap-master-2018-03-01.drv' failed
```
