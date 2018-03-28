From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-applets: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 16:22:15 +0000
Message-ID: <37987.c376947785@nixpkgs.nixlore.dev>
In-Reply-To: <37987@nixpkgs.nixlore.dev>
References: <37987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37987#issuecomment-376947785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37987&attempt_id=87997ed2-9108-485a-bfac-ca6da16a5c74)

Attempted: mate.mate-applets

Partial log (click to expand)
```
cannot build derivation '/nix/store/141qh0sk0wj978wq7p03k61lzgaay8rd-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgqs1hs22yjrj6i2wqzcmk9sbz35rx1d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f2vxqfkhjikz95k9zmirpflx6kyfqgjf-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gc23ykr6r8kfqjsgf6qrgfc9arh4jwqa-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c0d8avp0d08ajn1281b161pqjgf56d8p-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7lpdai2dwccfwmswiwqp6cpp48pm07jr-mate-desktop-1.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6jpx0iw1vq4ar23jnflic9z13fga11q3-gucharmap-10.0.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vikm2shas5bxjg9a8zj7348hrdmncmw0-mate-panel-1.20.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4r7h3574zyzbyj1f9h0byc48bq13dwzr-mate-applets-1.20.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4r7h3574zyzbyj1f9h0byc48bq13dwzr-mate-applets-1.20.1.drv' failed
```
