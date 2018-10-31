From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.SharpFont: 3.1.0 -> 4.0.1
Date: Wed, 31 Oct 2018 19:45:16 +0000
Message-ID: <49545.c434822615@nixpkgs.nixlore.dev>
In-Reply-To: <49545@nixpkgs.nixlore.dev>
References: <49545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49545#issuecomment-434822615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49545&attempt_id=4fd3fc01-3ae2-44a6-ad69-d6985ba82e49)

Attempted: dotnetPackages.SharpFont, openra

Partial log (click to expand)
```
cannot build derivation '/nix/store/1vn4brinc85fas9y11k2rry1lhyspmv6-Newtonsoft.Json-11.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r9jdhnqdi3l2xgk7h9z1l7vyb1nkpz2a-Open.NAT-2.1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xa94843s4hijyvqh4d0frk1b3bq4pw6v-RestSharp-105.2.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9hchhrcvnmrs0zd8s9vf4d4lzgbbq8jc-SharpFont-4.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nfsy11xcxxrw22y5z47vxv0w3ph1gvz4-SharpZipLib-0.86.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xk2djj33jpg5b5cw45m50p1wrqyh3n50-SmartIrc4net-0.4.5.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8ihjd6bmw6pc2mhixyhy4r4fv8nnb7dj-StyleCop.MSBuild-4.7.49.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/awp89g2jjidzavpblhyq8b9riv43ccrv-StyleCopPlus.MSBuild-4.7.49.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gx2v5zlbfl9p1l9xgxpay5d8ariz7kzz-openra-20180923.drv': 15 dependencies couldn't be built
error: build of '/nix/store/9hchhrcvnmrs0zd8s9vf4d4lzgbbq8jc-SharpFont-4.0.1.drv', '/nix/store/gx2v5zlbfl9p1l9xgxpay5d8ariz7kzz-openra-20180923.drv' failed
```
