From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Tue, 13 Feb 2018 10:32:17 +0000
Message-ID: <34888.c365221904@nixpkgs.nixlore.dev>
In-Reply-To: <34888@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#issuecomment-365221904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34888&attempt_id=96d7c3d9-e7f0-42b8-86a2-5e0e5133bd69)

Partial log (click to expand)
```
cannot build derivation '/nix/store/abhcmnb13wdgm4x94j8xv70kwkqb5jgx-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/q7x2vygi3zx94iznmhhc550v9nwrfyq5-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/5q0f27nqvgpwlx15pinpvi3b4kvfz2mx-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/gkqnak4fd86jlrjdl84dbvsa4qkran1y-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/sid4kn26d0nvhsz1qsx735icn3qq5mal-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/myjdc9w75zws6ngrsf9g0nb4brmka3a6-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/lxkalvjcwxbpnxjcdw08hiwpv1rdkmgv-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/15bj157l3b9qrrfx552vxvwxfb3asyzj-ripgrep-0.8.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x1mj2i30gx19k2w02rxmrj8bgr9mhz0r-ripgrep-0.8.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/x1mj2i30gx19k2w02rxmrj8bgr9mhz0r-ripgrep-0.8.0.drv' failed
```
