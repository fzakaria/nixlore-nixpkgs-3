From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: 0.4.0 -> 1.0.0
Date: Sun, 25 Mar 2018 09:28:29 +0000
Message-ID: <37756.c375956925@nixpkgs.nixlore.dev>
In-Reply-To: <37756@nixpkgs.nixlore.dev>
References: <37756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37756#issuecomment-375956925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37756&attempt_id=007fab10-74bc-4b03-a796-f65e56dda30d)

Attempted: hyperfine

Partial log (click to expand)
```
cannot build derivation '/nix/store/1pn2clhi3i8sq1q368facc95hh4svxyy-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/08slws8vilqcmxl6fbnz517vc2rjxsy3-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/3fzzzsfisg2h86rxs2avj2fyf752zn8b-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/p6b7f7yi62bs2b1fbl9l57a0x4k1nycb-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/1qal8y5zj5iaivi1aqrn9zkvfyxnibvx-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/5avkfqyb5282njn9ynk7dng49ac11vr7-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/2yzqibns6x0xviwgyrwvfr1nz8i4ywqf-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/01dcr0r70ydjjmcmapfvfka19zz1ha0h-hyperfine-1.0.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1476mfhg9nwy5r288yyq17sggmqnblv8-hyperfine-1.0.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1476mfhg9nwy5r288yyq17sggmqnblv8-hyperfine-1.0.0.drv' failed
```
