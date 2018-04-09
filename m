From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 0.1.1
Date: Mon, 09 Apr 2018 11:06:01 +0000
Message-ID: <36109.c379715523@nixpkgs.nixlore.dev>
In-Reply-To: <36109@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109#issuecomment-379715523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36109&attempt_id=9271b948-90e1-4f7b-a262-eb9b480ea71e)

Attempted: neovim-gtk

Partial log (click to expand)
```
cannot build derivation '/nix/store/qzbqjfrvp0xlfwl19jj9gzizklxhd7m9-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/gj2rsajhd7a127m49mp7360pr0ih02hc-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/9fvhpd2xnas77icmc2hi6py28cvva6mn-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/62hx0n9m300l1l93d25cnmrazp876k8r-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/vc34jlqvphknjzm8gab6kasc9vw63rnj-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/vjr612j1147n6j81fvppkq8hhmvck3xf-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/5hlnp1qyjw1ki4wafa6whhpfwn5az4qz-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/aczzi7dlql3v86b7sgc1h3glmy6cxz7x-neovim-gtk-0.1.1-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gc53y2zbjks0lwks4fq6msxxig1aprb8-neovim-gtk-0.1.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gc53y2zbjks0lwks4fq6msxxig1aprb8-neovim-gtk-0.1.1.drv' failed
```
