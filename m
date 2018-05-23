From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FeedReader 2.0
Date: Wed, 23 May 2018 01:17:06 +0000
Message-ID: <26090.c391189615@nixpkgs.nixlore.dev>
In-Reply-To: <26090@nixpkgs.nixlore.dev>
References: <26090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26090#issuecomment-391189615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26090&attempt_id=2c9ff1db-4f15-4f01-8456-1377f1c122b3)

Attempted: feedreader

Partial log (click to expand)
```
cannot build derivation '/nix/store/0v52gfmcssizvg75ykm37ll335gir2ij-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lr1691944p5f5qins2vq03c6nzrnsz75-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bvj3yvhiqjpz4xwbqnpjz6qk1dga19bw-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d7pljd0ldk2zzprlmixhgc6invf20d53-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bsh3smym4a5a9qp5p6wqb0205sq4lj17-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/slpjr07jmvn16z5jsps14zbcvpiavc09-libpeas-1.22.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/smzf06jwqrh8nx81634vs03id25xzs28-webkitgtk-2.20.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yaq79zw3n1840mpvffk21wjbybxvkqwr-gnome-online-accounts-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pc4fwf7js2g1s930g8p4j25jsfmjb1fh-FeedReader-2.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/pc4fwf7js2g1s930g8p4j25jsfmjb1fh-FeedReader-2.2.drv' failed
```
