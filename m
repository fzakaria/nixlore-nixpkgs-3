From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 21:20:01 +0000
Message-ID: <46362.c420429384@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420429384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=b202b564-1b46-4d5d-a70d-be094b206ce2)

Attempted: alacritty

Partial log (click to expand)
```
   Vendoring ws2_32-sys v0.2.1 (/private/tmp/nix-build-alacritty-unstable-2018-08-05-vendor.drv-0/source/cargo-home.4Ok/registry/src/github.com-1ecc6299db9ec823/ws2_32-sys-0.2.1) to /nix/store/7aw52wn8pcppggy92w5ga12gr46bgz4n-alacritty-unstable-2018-08-05-vendor/ws2_32-sys
   Vendoring x11-dl v2.18.3 (/private/tmp/nix-build-alacritty-unstable-2018-08-05-vendor.drv-0/source/cargo-home.4Ok/registry/src/github.com-1ecc6299db9ec823/x11-dl-2.18.3) to /nix/store/7aw52wn8pcppggy92w5ga12gr46bgz4n-alacritty-unstable-2018-08-05-vendor/x11-dl
   Vendoring xdg v2.1.0 (/private/tmp/nix-build-alacritty-unstable-2018-08-05-vendor.drv-0/source/cargo-home.4Ok/registry/src/github.com-1ecc6299db9ec823/xdg-2.1.0) to /nix/store/7aw52wn8pcppggy92w5ga12gr46bgz4n-alacritty-unstable-2018-08-05-vendor/xdg
   Vendoring xml-rs v0.7.0 (/private/tmp/nix-build-alacritty-unstable-2018-08-05-vendor.drv-0/source/cargo-home.4Ok/registry/src/github.com-1ecc6299db9ec823/xml-rs-0.7.0) to /nix/store/7aw52wn8pcppggy92w5ga12gr46bgz4n-alacritty-unstable-2018-08-05-vendor/xml-rs
   Vendoring yaml-rust v0.4.0 (/private/tmp/nix-build-alacritty-unstable-2018-08-05-vendor.drv-0/source/cargo-home.4Ok/registry/src/github.com-1ecc6299db9ec823/yaml-rust-0.4.0) to /nix/store/7aw52wn8pcppggy92w5ga12gr46bgz4n-alacritty-unstable-2018-08-05-vendor/yaml-rust
To use vendored sources, add this to your .cargo/config for this project:

builder for '/nix/store/7zqjmaaf0k5zl3yz5g9cc7z0x5vhki1j-alacritty-unstable-2018-08-05-vendor.drv' failed with exit code 2
cannot build derivation '/nix/store/x5y8kxq2cxbclphh113hd22g6kvamgmw-alacritty-unstable-2018-08-05.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x5y8kxq2cxbclphh113hd22g6kvamgmw-alacritty-unstable-2018-08-05.drv' failed
```
