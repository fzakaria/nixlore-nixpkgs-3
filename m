From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: init at 0.4.0
Date: Sat, 09 Jun 2018 16:56:40 +0000
Message-ID: <41726.c395983824@nixpkgs.nixlore.dev>
In-Reply-To: <41726@nixpkgs.nixlore.dev>
References: <41726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41726#issuecomment-395983824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41726&attempt_id=d1d22ae1-a9e9-47cd-99eb-aef7ea8a072a)

Attempted: dwm-status

Partial log (click to expand)
```
cannot build derivation '/nix/store/d3rwisc8c7v8014h4xb7fcgz8rbcqbfp-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/9sa8yv3xwz2sb2n27gpsilrixp3q9sp5-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/shby75cn3sfr3d0jjm00m1qcg1lq4gyk-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/1rq5aq6mm6lq4h4ks532xfgh02yk3gwn-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/9mj7md06x9xwy73nv7msk2l50np8yzzn-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/fws2aw2iw7r0fbsfjz5gy9nbck5m98ff-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/kss3l6r2xhbaa00jdwz0r09ggdcfkhf9-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/z9vb9pspvhrbnk0j3bzkhhyj2wii0qz4-dwm-status-0.4.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x3phs5lk29i0rj1qjq84x3h2f33j4pmv-dwm-status-0.4.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/x3phs5lk29i0rj1qjq84x3h2f33j4pmv-dwm-status-0.4.0.drv' failed
```
