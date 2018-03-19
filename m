From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mq-cli: init at 1.0.0
Date: Mon, 19 Mar 2018 19:29:17 +0000
Message-ID: <37376.c374339360@nixpkgs.nixlore.dev>
In-Reply-To: <37376@nixpkgs.nixlore.dev>
References: <37376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37376#issuecomment-374339360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37376&attempt_id=d6628021-00f6-47aa-9c0c-19bab9b315ed)

Attempted: mq-cli

Partial log (click to expand)
```
cannot build derivation '/nix/store/1pn2clhi3i8sq1q368facc95hh4svxyy-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/08slws8vilqcmxl6fbnz517vc2rjxsy3-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/3fzzzsfisg2h86rxs2avj2fyf752zn8b-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/r7gh9l88znwrlxszjc5nyqfjdrg2w74f-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/1qal8y5zj5iaivi1aqrn9zkvfyxnibvx-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/8fbfn8vwp4av46gv1sfc2vmbcvghzpg0-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/9kvwwb77wwhpczvl49m0gwjf6px18swg-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/5xn8apn9m74wma1sjmz998za8r8gbhbn-mq-cli-1.0.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vm53an0bi6mwzp7jmwp9a4lvjd5df3g7-mq-cli-1.0.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vm53an0bi6mwzp7jmwp9a4lvjd5df3g7-mq-cli-1.0.0.drv' failed
```
