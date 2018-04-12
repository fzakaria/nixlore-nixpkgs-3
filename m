From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.3 -> 1.0.4
Date: Thu, 12 Apr 2018 18:44:28 +0000
Message-ID: <38861.c380906016@nixpkgs.nixlore.dev>
In-Reply-To: <38861@nixpkgs.nixlore.dev>
References: <38861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38861#issuecomment-380906016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38861&attempt_id=5386d762-584f-4e27-a7b3-9c1f5357fcb7)

Attempted: brotli

Partial log (click to expand)
```
cannot build derivation '/nix/store/ciyjvw7nbs3ar24hymzvjwwhmwckhpql-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/j8fxv4wsgmnk78f808hxrqmp9ip0pyjp-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/gy2g1wwlp56gl27cli12sfy2smbf7wvh-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/8n5b4g42g2yx4f5zjavplh93dnalfadv-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/7kkhngfhcp6b5zlldj0lnnw0wg4wn97a-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ya2jlnfx133vj5rssq774cvldpzw8gjv-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/yvmah1xzf2szbr9fq8bjvdvgm554n4z2-libuv-1.19.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/dlh39wj63qdzapa4nxlwzd57gh3l770l-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/1npzcyvxf0wp8wx8gf0m7q32jkg9sjdk-brotli-1.0.4.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1npzcyvxf0wp8wx8gf0m7q32jkg9sjdk-brotli-1.0.4.drv' failed
```
