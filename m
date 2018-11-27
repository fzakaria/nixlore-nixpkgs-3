From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Tue, 27 Nov 2018 21:19:57 +0000
Message-ID: <51136.c442221099@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442221099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=fdf464ed-3a78-4c72-9ca1-c1b328f28941)

Attempted: rustup

Partial log (click to expand)
```
trying https://github.com/rust-lang/rustup.rs/archive/1.15.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   127    0   127    0     0    475      0 --:--:-- --:--:-- --:--:--   475
100  820k    0  820k    0     0   606k      0 --:--:--  0:00:01 --:--:--  873k
unpacking source archive /private/tmp/nix-build-source.drv-0/1.15.0.tar.gz
fixed-output derivation produced path '/nix/store/00dp00zxp1q52lh0d265hjm6mw66yxbp-source' with sha256 hash '1f0qz1msjj9ahwyqnr56bz7jlk7pa9zn3slmaawrx47vsx7bshw5' instead of the expected hash '19n9ynqxjcymii53x2dz9jn7wiz162h45zngb1ckw47l7h8mppds'
cannot build derivation '/nix/store/5m0m4qyrx8l50h4srp6x1q0y7w14rci5-rustup-1.15.0-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/73r22lld07r6bb1943razsyf7vqlx3nb-rustup-1.15.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/73r22lld07r6bb1943razsyf7vqlx3nb-rustup-1.15.0.drv' failed
```
