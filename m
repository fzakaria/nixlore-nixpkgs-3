From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1
Date: Thu, 28 Jun 2018 23:34:55 +0000
Message-ID: <42747.c401204009@nixpkgs.nixlore.dev>
In-Reply-To: <42747@nixpkgs.nixlore.dev>
References: <42747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42747#issuecomment-401204009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42747&attempt_id=24a3c0c0-a74f-4400-b6ad-04c7fb7630d1)

Attempted: llvm_6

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
cannot build derivation '/nix/store/qj46cq4c6yjgprab5297hla3axb3lq9x-llvm-6.0.1.drv': 9 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qj46cq4c6yjgprab5297hla3axb3lq9x-llvm-6.0.1.drv' failed
```
