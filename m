From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 1.2.0 -> 1.4.0
Date: Sun, 25 Nov 2018 23:57:16 +0000
Message-ID: <51041.c441485663@nixpkgs.nixlore.dev>
In-Reply-To: <51041@nixpkgs.nixlore.dev>
References: <51041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51041#issuecomment-441485663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51041&attempt_id=6b5faf96-dde3-47c3-a0db-93bb051661a1)

Attempted: dwm-status

Partial log (click to expand)
```
cannot build derivation '/nix/store/6bzb54zcqhxqgj4zmzs0j4apain0crxx-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1hm9s00vympr8l3vj4g0bjb9g5ks3fn5-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/b3xl74izggh5xy0kfja3ijdvzwrzmmwa-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/dgcn42fmjhmvkfbgzr2y10qrpbgxb53w-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/nk7yzv0z4654aqfp2sickswr82ic1fi0-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/x426m8qz6r4vsl1sfyzv4mvvvn7ji9pq-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/k17dmgldlpva0l3sy97cwpp7b520p20f-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/fx5a5shszrsbcww3r00xz3ls52qw70n1-dwm-status-1.4.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lwkrmmw010vzx47dhnfkcs76lm97lkaj-dwm-status-1.4.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/lwkrmmw010vzx47dhnfkcs76lm97lkaj-dwm-status-1.4.0.drv' failed
```
