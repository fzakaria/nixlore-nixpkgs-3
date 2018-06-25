From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.re: 1.7.1 -> 1.7.3
Date: Mon, 25 Jun 2018 10:22:25 +0000
Message-ID: <42551.c399904415@nixpkgs.nixlore.dev>
In-Reply-To: <42551@nixpkgs.nixlore.dev>
References: <42551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42551#issuecomment-399904415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42551&attempt_id=db594ae6-717c-4e9e-99af-64156f5ab06b)

Attempted: ocamlPackages.re, ocamlPackages.bap, libbap

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/29pmh1yrg335h3679ic94qgw1w7i75ma-libbap-master-2018-03-01
shrinking /nix/store/29pmh1yrg335h3679ic94qgw1w7i75ma-libbap-master-2018-03-01/lib/libbap.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/29pmh1yrg335h3679ic94qgw1w7i75ma-libbap-master-2018-03-01/lib
patching script interpreter paths in /nix/store/29pmh1yrg335h3679ic94qgw1w7i75ma-libbap-master-2018-03-01
checking for references to /build in /nix/store/29pmh1yrg335h3679ic94qgw1w7i75ma-libbap-master-2018-03-01...
/nix/store/96klkfzfqg20y2rj3pl69vs45ybhl1z5-ocaml4.05.0-re-1.7.3
/nix/store/ywlkn5s650wj2mkabkmky56qkvi2q3vx-ocaml4.05.0-bap-1.4.0
/nix/store/29pmh1yrg335h3679ic94qgw1w7i75ma-libbap-master-2018-03-01
```
