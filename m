From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.35.0 -> 0.36.0
Date: Thu, 12 Apr 2018 22:44:09 +0000
Message-ID: <38867.c380966775@nixpkgs.nixlore.dev>
In-Reply-To: <38867@nixpkgs.nixlore.dev>
References: <38867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38867#issuecomment-380966775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38867&attempt_id=25a2cd7d-e400-43be-a08e-c5e30edc6254)

Attempted: rust-bindgen

Partial log (click to expand)
```
cannot build derivation '/nix/store/pyg2w3yj1aywni78jjj4jk6wxvbw706y-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/wh8v1y72n99c6sid6h4s6blmm6yd2gr8-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/5mvqzzqd2lqc4qap0mcrp7p38f0cm6hq-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/v1bmm0z1yvajs6zmlcz3jnz0xifd3qmg-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/211ykpbhf7wljp94c408b61rsd5cn69y-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/3g1afpn8ylzk8vfnpag751hbn42b5kxr-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/6kfkgfripry5s4999bwfqis3fppanfsh-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/wmnrx0alk0zk8lpl86yjy3qlkqdqiiv3-rust-bindgen-0.36.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nmzy9mdzj70sddrw1mi2fi72sglalqnf-rust-bindgen-0.36.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/nmzy9mdzj70sddrw1mi2fi72sglalqnf-rust-bindgen-0.36.0.drv' failed
```
