From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook 0.1.5 -> 0.1.7
Date: Wed, 16 May 2018 14:25:00 +0000
Message-ID: <40580.c389537804@nixpkgs.nixlore.dev>
In-Reply-To: <40580@nixpkgs.nixlore.dev>
References: <40580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40580#issuecomment-389537804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40580&attempt_id=eb5ec8f5-60cf-4d6e-b62e-e21a287aee61)

Attempted: mdbook

Partial log (click to expand)
```
cannot build derivation '/nix/store/va8bqyfhcmzs22flmridllvij5s5yb92-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/adsxv41yc7s0bzg140cflf9cbd01zv0s-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/jiqvzirwymfn6jxym6hg3jh0s8p4lirx-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/39q7i83f4j7dskxcdn5384y4qr4jsc7f-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/lw96z44vpfclqvwg31yaga1psl54h9r2-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/n3vvaxgl771vlmz17gxxqfadgi61a2i1-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/1gfqddggig9difda7qqaqlkwfwcy45l9-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/1a66ffp8q5q9x6lqvp4y9y3qig0wk3a7-mdbook-0.1.7-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q431ynv3r1h85d5lcdjibh8nibwyszq2-mdbook-0.1.7.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/q431ynv3r1h85d5lcdjibh8nibwyszq2-mdbook-0.1.7.drv' failed
```
