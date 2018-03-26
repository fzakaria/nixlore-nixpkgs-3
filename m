From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 6.3.0 -> 7.0.0
Date: Mon, 26 Mar 2018 12:56:51 +0000
Message-ID: <37859.c376156011@nixpkgs.nixlore.dev>
In-Reply-To: <37859@nixpkgs.nixlore.dev>
References: <37859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37859#issuecomment-376156011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37859&attempt_id=5504481f-07bf-447a-a83b-361d766f3c0e)

Attempted: fd

Partial log (click to expand)
```
cannot build derivation '/nix/store/1pn2clhi3i8sq1q368facc95hh4svxyy-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/08slws8vilqcmxl6fbnz517vc2rjxsy3-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/3fzzzsfisg2h86rxs2avj2fyf752zn8b-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/p6b7f7yi62bs2b1fbl9l57a0x4k1nycb-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/1qal8y5zj5iaivi1aqrn9zkvfyxnibvx-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/5avkfqyb5282njn9ynk7dng49ac11vr7-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/2yzqibns6x0xviwgyrwvfr1nz8i4ywqf-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/xdcjzf61z25am43kran2dlligk2yzyqv-fd-7.0.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/16fan0xl9fv6nfhm7ly5rdg3mq5kml3c-fd-7.0.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/16fan0xl9fv6nfhm7ly5rdg3mq5kml3c-fd-7.0.0.drv' failed
```
