From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Thu, 15 Feb 2018 19:27:03 +0000
Message-ID: <34888.c366035054@nixpkgs.nixlore.dev>
In-Reply-To: <34888@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#issuecomment-366035054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34888&attempt_id=e932d493-6563-4fa6-98fe-031c76a63896)

Partial log (click to expand)
```
cannot build derivation '/nix/store/phxvsacm9fscdc34kqhffh4m2q7vbhgh-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/83qr95ip9y1rjw538vfvn4893zca3sy3-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/lba9xlwr92h6bq8gkdzli59chqli3q3i-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/203x9kqfg4hzk4bym4zr1rg5zgra5p3v-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/vafvjkb28ms4cc5mz964acr26bkd5hnl-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/c3rvsymm70234ymfdl9vn6a6jrvkv7i2-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/c3fyrgq7w8midwqappsxdxwz2947z4w1-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/0ihsqw4pfmxgsa6rrgirjiifrj3xp34z-ripgrep-0.8.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d6vkjg91v3x81kzw7n8yv0cpfki906pz-ripgrep-0.8.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/d6vkjg91v3x81kzw7n8yv0cpfki906pz-ripgrep-0.8.0.drv' failed
```
