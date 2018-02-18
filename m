From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: init at 1.8.6
Date: Sun, 18 Feb 2018 16:35:13 +0000
Message-ID: <35103.c366528216@nixpkgs.nixlore.dev>
In-Reply-To: <35103@nixpkgs.nixlore.dev>
References: <35103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35103#issuecomment-366528216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35103&attempt_id=f78c420d-9554-4d8f-b598-75a1e60419c7)

Partial log (click to expand)
```
cannot build derivation '/nix/store/apsv8rlmpvgizr0f06csflhc7y4yhmdv-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/8mipp70kwp7bkxiz6ylyxlqsfqxlb6pk-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/7shhd7gnznc9knnhvz74mz3kr3wjjwsy-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/1jgbhra3z2hibkkdmwnli3fqr8s028m8-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/prckgsm3fhb9i11vg7x20qg964rg269r-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/5d4qsbv8545svcay45v4zzdji2b2f4w5-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/sv5cq2948fpj304v63h8ykd8v21j4l1d-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/ydfy23hqwx0mn7cvhfj2zximn21106hl-watchexec-1.8.6-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4bl3j0g4nqa61xb57mh97kz68w6cm71l-watchexec-1.8.6.drv': 3 dependencies couldn't be built
error: build of '/nix/store/4bl3j0g4nqa61xb57mh97kz68w6cm71l-watchexec-1.8.6.drv' failed
```
