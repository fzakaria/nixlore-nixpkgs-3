From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 2.6.8 -> 2.7.0
Date: Wed, 08 Aug 2018 21:49:02 +0000
Message-ID: <44765.c411563542@nixpkgs.nixlore.dev>
In-Reply-To: <44765@nixpkgs.nixlore.dev>
References: <44765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44765#issuecomment-411563542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44765&attempt_id=84476779-6b5d-4c2d-9ae5-d9da8cdc3f65)

Attempted: knot-dns

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h82zrc0rciir9gx1shqfcv233ig4kz6l-knot-dns-2.7.0/lib
patching script interpreter paths in /nix/store/h82zrc0rciir9gx1shqfcv233ig4kz6l-knot-dns-2.7.0
checking for references to /build in /nix/store/h82zrc0rciir9gx1shqfcv233ig4kz6l-knot-dns-2.7.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/gaxqaj3yndaq15hramr9capx095j7k10-knot-dns-2.7.0-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gaxqaj3yndaq15hramr9capx095j7k10-knot-dns-2.7.0-dev/lib
patching script interpreter paths in /nix/store/gaxqaj3yndaq15hramr9capx095j7k10-knot-dns-2.7.0-dev
checking for references to /build in /nix/store/gaxqaj3yndaq15hramr9capx095j7k10-knot-dns-2.7.0-dev...
/nix/store/4wj92v2kr6yhr60x5l2y4rsxrcbzs4nv-knot-dns-2.7.0-bin
```
