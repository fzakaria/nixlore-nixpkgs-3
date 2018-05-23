From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: init at 0.6.0
Date: Wed, 23 May 2018 02:17:39 +0000
Message-ID: <40922.c391198801@nixpkgs.nixlore.dev>
In-Reply-To: <40922@nixpkgs.nixlore.dev>
References: <40922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40922#issuecomment-391198801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40922&attempt_id=ad6999ab-e9c3-42d3-96d5-773d721ae6ab)

Attempted: rust-cbindgen

Partial log (click to expand)
```
cannot build derivation '/nix/store/8hyymkzvm762b0hig8lpj2ldjxik6yri-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/zrzdmsm2gb5shygzs8677hsvcb9r5s2z-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/ggdcil5j08nvqxb9fi1s6r11h0ga3zgq-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/nws4ya7mgcpjqwg0gxzd2c0ld2qf1571-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/r50m2ks8lpicaayp167lj5743w8g3qz5-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/i846rx9xy74cjv5ldqi8lwwzhj6ji22r-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/1pbdgwxahhklv2nkzczh3lqhhffqw43a-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/i6awi4d1sgp07p72l3kqbx9jyzl3xb6h-rust-cbindgen-0.6.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lav72aaiddbr0c2sn1h3vv95pq7r14ag-rust-cbindgen-0.6.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lav72aaiddbr0c2sn1h3vv95pq7r14ag-rust-cbindgen-0.6.0.drv' failed
```
