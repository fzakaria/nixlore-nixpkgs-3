From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 1.1.1 -> 1.1.2
Date: Tue, 07 Aug 2018 20:07:42 +0000
Message-ID: <44609.c411185038@nixpkgs.nixlore.dev>
In-Reply-To: <44609@nixpkgs.nixlore.dev>
References: <44609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44609#issuecomment-411185038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44609&attempt_id=2c1600eb-5b66-493f-bb23-9ae0d2c9e8f2)

Attempted: dwm-status

Partial log (click to expand)
```
cannot build derivation '/nix/store/12zkwsvqfr9b5c77bik8dcp62kyarj9x-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/flb1v11a34gm2kd8pvw5ayhcknbylm70-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/0nijnksyd0fh0cfijy5wdp9svsmf64k3-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/l69gwj8n2jif22h2xsvjxb82m3wq41yr-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/hcrj5jn9qrv3826q0lw477c1xjg0a8vk-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/0si8p5kmhzbrpwcxx7vqzxafb61c9cmp-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/70anas8q8ckaksz9sgasd6iaj3m290v2-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/zjanv01hziva5a8dqn45hy8faxwlmycj-dwm-status-1.1.2-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pazb87fijj7n362rj45i3p5ylhbd5306-dwm-status-1.1.2.drv': 3 dependencies couldn't be built
error: build of '/nix/store/pazb87fijj7n362rj45i3p5ylhbd5306-dwm-status-1.1.2.drv' failed
```
