From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.4 -> 1.0.5
Date: Thu, 28 Jun 2018 04:53:45 +0000
Message-ID: <42702.c400910343@nixpkgs.nixlore.dev>
In-Reply-To: <42702@nixpkgs.nixlore.dev>
References: <42702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42702#issuecomment-400910343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42702&attempt_id=4c8c084b-2ec3-4f83-b6a2-390e7e634f1f)

Attempted: brotli

Partial log (click to expand)
```
cannot build derivation '/nix/store/73ch6rdcr6dyhrz3s1b68da2g5ssw7x2-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/rkmm8lnfx9h3l2wx6zpfxd6l4nvvxgfb-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/3bgv6ydirk55imi1qpmj9w54qghcxzlz-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/45fdx5xcqgrm2kgcrhqzxzp9viqwivhf-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/i7k6kikb9znhya49xgcbjw2vrwr5w63m-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9s926yw1ff5s8qpijq9xy82vk0c1wc2r-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/g74rwszlxvxgx9rmd4la0p4cl816qlj0-libuv-1.20.3.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/h5657df1llavqy3rckky0qpkqawls0q3-cmake-3.11.2.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/y46vrqsl8qsmpa5b8c0fr2pim2ixyqxs-brotli-1.0.5.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y46vrqsl8qsmpa5b8c0fr2pim2ixyqxs-brotli-1.0.5.drv' failed
```
