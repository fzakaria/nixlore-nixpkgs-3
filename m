From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: init at 0.6.0
Date: Wed, 23 May 2018 02:23:54 +0000
Message-ID: <40922.c391199725@nixpkgs.nixlore.dev>
In-Reply-To: <40922@nixpkgs.nixlore.dev>
References: <40922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40922#issuecomment-391199725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40922&attempt_id=eb589c20-f616-432c-b1d1-1bc61dd1d935)

Attempted: rust-cbindgen

Partial log (click to expand)
```
cannot build derivation '/nix/store/qx405wklphgng1z6l90zh1qzmgi82wdq-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/217vpwj6k0xjk4p70mn0gmcgk8rjbx1c-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/rfc3d0kbyfhcg0naz3qrnbqdcb9d2dph-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/1w4g6idpd8wv3phd2i43b48a14gya783-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/mljnximx9qxs6wc3jkrycj4dh2530c8p-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/vqvfnfyi783w3bafm1m0xa7jpxvqg5qs-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/n1wzxv6l3nmqy0l0mw488lx10jq7c2ks-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/4vvs82hr6sc1mnxind19jzf715hval7p-rust-cbindgen-0.6.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ya21nqrpk8d5xwqwbhwv6lgvsl9ag7cp-rust-cbindgen-0.6.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/ya21nqrpk8d5xwqwbhwv6lgvsl9ag7cp-rust-cbindgen-0.6.0.drv' failed
```
