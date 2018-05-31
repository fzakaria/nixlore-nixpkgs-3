From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-edit: 0.1.6 -> 0.3.0-beta.1
Date: Thu, 31 May 2018 10:02:02 +0000
Message-ID: <41301.c393481210@nixpkgs.nixlore.dev>
In-Reply-To: <41301@nixpkgs.nixlore.dev>
References: <41301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41301#issuecomment-393481210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41301&attempt_id=f88815f3-1aba-4edd-9673-296619511af7)

Attempted: cargo-edit

Partial log (click to expand)
```
cannot build derivation '/nix/store/968786gqlsc9av3bhym3wfwslg51qssj-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/0k6654nxy2nxwadgrpz5mqajqy0qdpbw-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/dbxyfj2hgvq0nxy705k6xngxsahgmr0w-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/sv160xq3bs691080ah2iwwqrg69h5z0f-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/fsaj8bh4akdi6d6wa9is5pvfnx7g6wd1-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/s2gmz1i9v4gsxlwg90p6i9fnvxzw9bcr-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/bjykj5a101hl72m7fj7fbx02b0w9f5hh-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/fh5ssbs1kkcnwbrmjhiisixqfxwzhahd-cargo-edit-0.3.0-beta.1-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hf4hr7xw6px188rc1nr3wlgs9wq38s5m-cargo-edit-0.3.0-beta.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hf4hr7xw6px188rc1nr3wlgs9wq38s5m-cargo-edit-0.3.0-beta.1.drv' failed
```
