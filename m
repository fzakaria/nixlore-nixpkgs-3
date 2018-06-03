From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-bt: init at 2018-06-04
Date: Sun, 03 Jun 2018 12:39:53 +0000
Message-ID: <41402.c394159636@nixpkgs.nixlore.dev>
In-Reply-To: <41402@nixpkgs.nixlore.dev>
References: <41402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41402#issuecomment-394159636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41402&attempt_id=ed106c2f-2b57-402e-83c7-00c9f5822a85)

Attempted: synapse-bt

Partial log (click to expand)
```
cannot build derivation '/nix/store/xww9d8pzx5xxlmxxm2x4p8jhbv1w2hsz-rust_curl-0.4.8.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/a77rdkim4g6pm3k0pqz5x6nms09b6krc-rust_libgit2-sys-0.6.16.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/9kmgbiglmzbb71srmkl5l16z57kz0lq3-rust_crates-io-0.11.0.drv': 24 dependencies couldn't be built
cannot build derivation '/nix/store/bsh3m0zb0h9zifh19b6qrx278hhiprpl-rust_git2-0.6.8.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/2wdfp2kgdqgjgwmh4f024mb6l3imrl0n-rust_git2-curl-0.7.0.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/fn4cl7503jqxnfxbykyjgbbhpfpbdbwx-rust_cargo-0.22.0.drv': 65 dependencies couldn't be built
cannot build derivation '/nix/store/dl27pahh4xrwdckgiirbzxb1qjzqcijk-rust_cargo-vendor-0.1.13.drv': 66 dependencies couldn't be built
cannot build derivation '/nix/store/7ffmfzz97kv3x17fybvid72a1qchgbr3-synapse-bt-unstable-2018-06-04-vendor.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/c50dm8g2pnlcf22b3ly8djhb00gsl38z-synapse-bt-unstable-2018-06-04.drv': 6 dependencies couldn't be built
error: build of '/nix/store/c50dm8g2pnlcf22b3ly8djhb00gsl38z-synapse-bt-unstable-2018-06-04.drv' failed
```
