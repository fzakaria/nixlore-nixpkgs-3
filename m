From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stog: 0.17.0 -> 0.18.0
Date: Sun, 29 Jul 2018 14:25:08 +0000
Message-ID: <44193.c408681297@nixpkgs.nixlore.dev>
In-Reply-To: <44193@nixpkgs.nixlore.dev>
References: <44193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44193#issuecomment-408681297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44193&attempt_id=542c18ad-442d-47b8-a267-b4736f13579b)

Attempted: stog

Partial log (click to expand)
```
shrinking /nix/store/057am9j4awsfr6yh0zg4l14azcnd4bmx-ocaml4.06.1-uri-1.9.6/lib/ocaml/4.06.1/site-lib/uri/services_full/uri_services_full.cmxs
shrinking /nix/store/057am9j4awsfr6yh0zg4l14azcnd4bmx-ocaml4.06.1-uri-1.9.6/lib/ocaml/4.06.1/site-lib/uri/services/uri_services.cmxs
shrinking /nix/store/057am9j4awsfr6yh0zg4l14azcnd4bmx-ocaml4.06.1-uri-1.9.6/lib/ocaml/4.06.1/site-lib/uri/top/uri_top.cmxs
shrinking /nix/store/057am9j4awsfr6yh0zg4l14azcnd4bmx-ocaml4.06.1-uri-1.9.6/lib/ocaml/4.06.1/site-lib/uri/uri.cmxs
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/057am9j4awsfr6yh0zg4l14azcnd4bmx-ocaml4.06.1-uri-1.9.6/lib
patching script interpreter paths in /nix/store/057am9j4awsfr6yh0zg4l14azcnd4bmx-ocaml4.06.1-uri-1.9.6
checking for references to /build in /nix/store/057am9j4awsfr6yh0zg4l14azcnd4bmx-ocaml4.06.1-uri-1.9.6...
cannot build derivation '/nix/store/7jbj17yd5v256ffcc9g2qz45xghwmd57-stog-0.18.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/7jbj17yd5v256ffcc9g2qz45xghwmd57-stog-0.18.0.drv' failed
```
