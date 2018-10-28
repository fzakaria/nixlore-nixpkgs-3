From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] defaultCrateOverrides: add serde_derive
Date: Sun, 28 Oct 2018 22:40:06 +0000
Message-ID: <49373.c433748865@nixpkgs.nixlore.dev>
In-Reply-To: <49373@nixpkgs.nixlore.dev>
References: <49373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49373#issuecomment-433748865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49373&attempt_id=6b44bca6-b976-43ef-8a6d-e7abb6c4a8ae)

Attempted: cargo-vendor

Partial log (click to expand)
```
cannot build derivation '/nix/store/cz8f3qdqpv49idr5rc0lpax23lmjx8r5-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/zqix14w1b856sighsdxrr299511i8wpw-rust_curl-sys-0.3.15.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1kjg60w9zznvhh4ksk7vf3jq4j2f0ngm-rust_curl-0.4.8.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/gs63nkjd18gf0cf7rvj83fwg7ryklxqa-rust_libgit2-sys-0.6.16.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/wh1msg1mkqxwc2vx904hm2mil01zm35c-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/59v5yhwjyipq1nb0smrz8ix4f5g7wxyj-rust_git2-0.6.8.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/4lqk6gj31ixz1j7vzsq2rigj3jij6vhf-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/mqyir1kk5y6wa8f5ac2sljwcj3m966js-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/zfhr61dwj46b7q1b58d0bs99yfn69agq-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
error: build of '/nix/store/zfhr61dwj46b7q1b58d0bs99yfn69agq-rust_cargo-vendor-0.1.13.drv' failed
```
