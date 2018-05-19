From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: Fix darwin.
Date: Sat, 19 May 2018 11:38:40 +0000
Message-ID: <40752.c390399168@nixpkgs.nixlore.dev>
In-Reply-To: <40752@nixpkgs.nixlore.dev>
References: <40752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40752#issuecomment-390399168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40752&attempt_id=33631a7c-b2a1-4fe1-8218-329f7ad9d527)

Attempted: alacritty

Partial log (click to expand)
```
cannot build derivation '/nix/store/84na393x1c9fz0dg38mr9wjy9ipvrx5n-rust_curl-0.4.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/32qzfln4jm73a8rfsp2g005fyajpgk9g-rust_libgit2-sys-0.6.16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ksynndvp97am6bdddbciv5gjv7gyh070-rust_crates-io-0.11.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cxwcj0v4mc2giqyfp0ysnbm7z26ci1n1-rust_git2-0.6.8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q4v0f2qjb454v0w667c8fhhw6hv2my0i-rust_git2-curl-0.7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kw96b9qnrv0wiwbfjxc7b3cpbd08whpv-rust_cargo-0.22.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cyxhq07vmk985rr1n9mrc7z714d9w1lp-rust_cargo-vendor-0.1.13.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/xrdirlvjhhzw8fjpijsb5m7fcj23qd4b-alacritty-unstable-2018-05-09-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xx8mshil9y63ndbr9inz5lx94xzhfvvs-alacritty-unstable-2018-05-09.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xx8mshil9y63ndbr9inz5lx94xzhfvvs-alacritty-unstable-2018-05-09.drv' failed
```
