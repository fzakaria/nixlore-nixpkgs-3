From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Tue, 27 Nov 2018 21:19:44 +0000
Message-ID: <51136.c442221037@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442221037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=910f0be1-9480-4a67-b8a0-af511671da27)

Attempted: rustup

Partial log (click to expand)
```
trying https://github.com/rust-lang/rustup.rs/archive/1.15.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   127    0   127    0     0   1395      0 --:--:-- --:--:-- --:--:--  1395
100  820k    0  820k    0     0  2890k      0 --:--:-- --:--:-- --:--:-- 2890k
unpacking source archive /build/1.15.0.tar.gz
fixed-output derivation produced path '/nix/store/00dp00zxp1q52lh0d265hjm6mw66yxbp-source' with sha256 hash '1f0qz1msjj9ahwyqnr56bz7jlk7pa9zn3slmaawrx47vsx7bshw5' instead of the expected hash '19n9ynqxjcymii53x2dz9jn7wiz162h45zngb1ckw47l7h8mppds'
cannot build derivation '/nix/store/afz66qq4zlk8qbf6z1gc7p96y7lrk1g2-rustup-1.15.0-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/78h942zcgmzw1vj9cgbylnl5rfm0j6jq-rustup-1.15.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/78h942zcgmzw1vj9cgbylnl5rfm0j6jq-rustup-1.15.0.drv' failed
```
