From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.10.0
Date: Sun, 28 Oct 2018 22:40:42 +0000
Message-ID: <49331.c433748929@nixpkgs.nixlore.dev>
In-Reply-To: <49331@nixpkgs.nixlore.dev>
References: <49331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49331#issuecomment-433748929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49331&attempt_id=b40a25ab-64ea-42b0-971f-280ecf13b260)

Attempted: pijul

Partial log (click to expand)
```
cannot build derivation '/nix/store/1s0kswy9caa8fllj6gpbdb2pgsr4da39-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/y9bx530ci0xzs7744xazah5v0a4h01kl-rust_crates-io-0.11.0.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/255bl7fhn0i1dgw50c3grv16nv21yx17-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/55bnasa7gf7ni4pwzp98hlnkhbkvrp4m-rust_git2-curl-0.7.0.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/nm8d7fl4i2c8w10r3qhzvki4d2xzbdxi-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/r7bq8w0hfsw9z8bp5h9wiiqpzs0ncly8-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/by2d4v9rzz0isiipf6qblc5v0175dmyn-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/whc5gjmb86qiisswx1yaamnnvgvjidbn-pijul-0.10.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jp0bl5j0li6cvi3vl573sm5qlw9xmsya-pijul-0.10.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/jp0bl5j0li6cvi3vl573sm5qlw9xmsya-pijul-0.10.0.drv' failed
```
