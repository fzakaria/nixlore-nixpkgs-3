From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Wed, 31 Oct 2018 00:54:13 +0000
Message-ID: <48734.c434523050@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-434523050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=89fd156d-5c56-4e3c-aa82-f02e397fd5f6)

Attempted: cairo, nghttp2

Partial log (click to expand)
```
cannot build derivation '/nix/store/naag6qd60p64ikva12rn6ahcdc5k77s0-apple-framework-CoreServices.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/jyq4q5p4k6a7kbic0ah3dwjzrhg93hs3-apple-framework-CoreText.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/vqwj7phb33x95k2wj79pfbah22l706jk-apple-framework-ImageIO.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pcs3909ab1x8my5pqfbgw1cjq01rqhx1-apple-framework-ApplicationServices.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/k5r247ccggyhsmjppx48y137br491hb3-apple-framework-CoreVideo.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/d5xn3g1skj6iz0kpm5pnhvwriaxqv18f-apple-framework-Foundation.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/v9byhamlwn5zkaqxbdq3b8xjrii7dxbn-apple-framework-QuartzCore.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/h2nmiw8pywxdpnwyafv36xl45xmwair6-apple-framework-Carbon.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/xnfzk15d2g6jrjy8ysw6mbhv6mybw73l-cairo-1.16.0.drv': 18 dependencies couldn't be built
error: build of '/nix/store/8gljzd54nqrijrxmgwqx7j6gfls6apl5-nghttp2-1.34.0.drv', '/nix/store/xnfzk15d2g6jrjy8ysw6mbhv6mybw73l-cairo-1.16.0.drv' failed
```
