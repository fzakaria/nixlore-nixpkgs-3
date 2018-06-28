From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.4 -> 1.0.5
Date: Thu, 28 Jun 2018 04:23:26 +0000
Message-ID: <42702.c400906514@nixpkgs.nixlore.dev>
In-Reply-To: <42702@nixpkgs.nixlore.dev>
References: <42702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42702#issuecomment-400906514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42702&attempt_id=ad93fe3f-4286-4926-92b5-49cb685fbd26)

Attempted: nix, nixUnstable

Partial log (click to expand)
```
cannot build derivation '/nix/store/45fdx5xcqgrm2kgcrhqzxzp9viqwivhf-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/i7k6kikb9znhya49xgcbjw2vrwr5w63m-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9s926yw1ff5s8qpijq9xy82vk0c1wc2r-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/g74rwszlxvxgx9rmd4la0p4cl816qlj0-libuv-1.20.3.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/h5657df1llavqy3rckky0qpkqawls0q3-cmake-3.11.2.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/y50wahx3hwq49d0mivdpc36z098a82dx-aws-sdk-cpp-1.4.70.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/y46vrqsl8qsmpa5b8c0fr2pim2ixyqxs-brotli-1.0.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/iyjzy4wslpshv29i523pgs972yvm3hlg-nix-2.0.4.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/xlxxf6z6n0x9l2qmw736zjhszx4bbcxd-nix-2.1pre6148_a4aac7f.drv': 21 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/iyjzy4wslpshv29i523pgs972yvm3hlg-nix-2.0.4.drv', '/nix/store/xlxxf6z6n0x9l2qmw736zjhszx4bbcxd-nix-2.1pre6148_a4aac7f.drv' failed
```
