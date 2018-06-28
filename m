From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.utop: 1.19.3 -> 2.1.0
Date: Thu, 28 Jun 2018 21:00:47 +0000
Message-ID: <42734.c401171913@nixpkgs.nixlore.dev>
In-Reply-To: <42734@nixpkgs.nixlore.dev>
References: <42734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42734#issuecomment-401171913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42734&attempt_id=74a3d104-498c-42ba-babd-1e26672d5a0f)

Attempted: libbap

Partial log (click to expand)
```
shrinking /nix/store/vylykvnjbc4hr2m942rjn69dqjc846jm-ocaml-ctypes-0.13.1/lib/ocaml/4.06.1/site-lib/ctypes/ctypes-foreign-threaded.cmxs
shrinking /nix/store/vylykvnjbc4hr2m942rjn69dqjc846jm-ocaml-ctypes-0.13.1/lib/ocaml/4.06.1/site-lib/ctypes/dllctypes-foreign-base_stubs.so
shrinking /nix/store/vylykvnjbc4hr2m942rjn69dqjc846jm-ocaml-ctypes-0.13.1/lib/ocaml/4.06.1/site-lib/ctypes/ctypes-foreign-base.cmxs
shrinking /nix/store/vylykvnjbc4hr2m942rjn69dqjc846jm-ocaml-ctypes-0.13.1/lib/ocaml/4.06.1/site-lib/ctypes/ctypes-top.cmxs
shrinking /nix/store/vylykvnjbc4hr2m942rjn69dqjc846jm-ocaml-ctypes-0.13.1/lib/ocaml/4.06.1/site-lib/ctypes/dllctypes_stubs.so
shrinking /nix/store/vylykvnjbc4hr2m942rjn69dqjc846jm-ocaml-ctypes-0.13.1/lib/ocaml/4.06.1/site-lib/ctypes/ctypes.cmxs
patching script interpreter paths in /nix/store/vylykvnjbc4hr2m942rjn69dqjc846jm-ocaml-ctypes-0.13.1
checking for references to /build in /nix/store/vylykvnjbc4hr2m942rjn69dqjc846jm-ocaml-ctypes-0.13.1...
cannot build derivation '/nix/store/hlxrzih263kfi65hkf0wkgl9khijcfmh-libbap-master-2018-03-01.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hlxrzih263kfi65hkf0wkgl9khijcfmh-libbap-master-2018-03-01.drv' failed
```
