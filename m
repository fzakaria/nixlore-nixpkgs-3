From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.{uunf,uucp,uuseg}: 10.0 -> 11.0.0
Date: Mon, 30 Jul 2018 09:47:46 +0000
Message-ID: <44220.c408808718@nixpkgs.nixlore.dev>
In-Reply-To: <44220@nixpkgs.nixlore.dev>
References: <44220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44220#issuecomment-408808718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44220&attempt_id=2e8a5c58-e4b5-45bd-a1cc-2743829c04c0)

Attempted: stog, jackline

Partial log (click to expand)
```
moving /nix/store/jl50ky8lq18ss5xv15y33h9mq8bhk6ig-ocaml4.06.1-tls-0.9.0/doc to /nix/store/jl50ky8lq18ss5xv15y33h9mq8bhk6ig-ocaml4.06.1-tls-0.9.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/jl50ky8lq18ss5xv15y33h9mq8bhk6ig-ocaml4.06.1-tls-0.9.0
shrinking /nix/store/jl50ky8lq18ss5xv15y33h9mq8bhk6ig-ocaml4.06.1-tls-0.9.0/lib/ocaml/4.06.1/site-lib/tls/tls-lwt.cmxs
shrinking /nix/store/jl50ky8lq18ss5xv15y33h9mq8bhk6ig-ocaml4.06.1-tls-0.9.0/lib/ocaml/4.06.1/site-lib/tls/tls.cmxs
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jl50ky8lq18ss5xv15y33h9mq8bhk6ig-ocaml4.06.1-tls-0.9.0/lib
patching script interpreter paths in /nix/store/jl50ky8lq18ss5xv15y33h9mq8bhk6ig-ocaml4.06.1-tls-0.9.0
checking for references to /build in /nix/store/jl50ky8lq18ss5xv15y33h9mq8bhk6ig-ocaml4.06.1-tls-0.9.0...
cannot build derivation '/nix/store/4qz8cqr1pszj8bckgdmz2clgxxfwczk4-jackline-2017-12-24.drv': 2 dependencies couldn't be built
error: build of '/nix/store/07kcidr4jkzj5c30fnc38d4qhfajqvyb-stog-0.18.0.drv', '/nix/store/4qz8cqr1pszj8bckgdmz2clgxxfwczk4-jackline-2017-12-24.drv' failed
```
