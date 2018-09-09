From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: 0.9.0 -> 0.11.0
Date: Sun, 09 Sep 2018 13:40:05 +0000
Message-ID: <46393.c419716698@nixpkgs.nixlore.dev>
In-Reply-To: <46393@nixpkgs.nixlore.dev>
References: <46393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46393#issuecomment-419716698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46393&attempt_id=ed521db9-7b13-4554-b496-f93477bbebce)

Attempted: pyre

Partial log (click to expand)
```
-> stderr:
Fatal error: exception (runtime-lib/runtime.ml.E "comparison failed"
  ((switch true) vs (switch false) (Loc src/config/discover.ml:205:15)))
Raised at file "src/configurator.ml", line 511, characters 13-22
Called from file "src/config/discover.ml", line 136, characters 2-1023
make: *** [Makefile:5: default] Error 1
builder for '/nix/store/i0if6p886q14jak4v7r0wncq9nrny9rw-ocaml4.06.1-core-0.11.2.drv' failed with exit code 2
cannot build derivation '/nix/store/zb538q8czvp8wx9nfzz5j4yi318p4q9r-pyre-0.0.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/afjif7357sl7czr2670sn9waarx0zx71-pyre-check-0.0.11.drv': 1 dependencies couldn't be built
error: build of '/nix/store/afjif7357sl7czr2670sn9waarx0zx71-pyre-check-0.0.11.drv' failed
```
