From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parity: new release 1.10.0
Date: Tue, 27 Mar 2018 20:50:39 +0000
Message-ID: <37618.c376670793@nixpkgs.nixlore.dev>
In-Reply-To: <37618@nixpkgs.nixlore.dev>
References: <37618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37618#issuecomment-376670793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37618&attempt_id=b2aa908a-9f1f-4b92-a58f-c83368b705ac)

Attempted: parity, parity-beta

Partial log (click to expand)
```
cannot build derivation '/nix/store/3fzzzsfisg2h86rxs2avj2fyf752zn8b-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/p6b7f7yi62bs2b1fbl9l57a0x4k1nycb-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/1qal8y5zj5iaivi1aqrn9zkvfyxnibvx-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/5avkfqyb5282njn9ynk7dng49ac11vr7-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/2yzqibns6x0xviwgyrwvfr1nz8i4ywqf-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/9xx8zp7ivxj0nbk17yc6igc0jjsgqimi-parity-1.10.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ffsflbrah9wy2srpqiqiwm61kplnrm5w-parity-1.9.5-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0fnfmvdabqfxap2rfdylgybcdifapyaa-parity-1.10.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/06kqj3738r7vs5facyw5q3ykqnv5k94r-parity-1.9.5.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/06kqj3738r7vs5facyw5q3ykqnv5k94r-parity-1.9.5.drv', '/nix/store/0fnfmvdabqfxap2rfdylgybcdifapyaa-parity-1.10.0.drv' failed
```
