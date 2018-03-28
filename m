From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.pluma: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 09:21:39 +0000
Message-ID: <37975.c376819928@nixpkgs.nixlore.dev>
In-Reply-To: <37975@nixpkgs.nixlore.dev>
References: <37975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37975#issuecomment-376819928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37975&attempt_id=2ece8e5d-aeff-46e0-bf60-d232e5c58c38)

Attempted: mate.pluma

Partial log (click to expand)
```
building of '/nix/store/hbh7hc1fmhgrf854fw2adjxzfq4dlvjx-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/141qh0sk0wj978wq7p03k61lzgaay8rd-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgqs1hs22yjrj6i2wqzcmk9sbz35rx1d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f2vxqfkhjikz95k9zmirpflx6kyfqgjf-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gc23ykr6r8kfqjsgf6qrgfc9arh4jwqa-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c0d8avp0d08ajn1281b161pqjgf56d8p-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7lpdai2dwccfwmswiwqp6cpp48pm07jr-mate-desktop-1.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3fiq64sibymczwym9i6m547191kkifsv-libpeas-1.22.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bdr8wmyjg1bna91vknlzms4i2i0k0mr7-pluma-1.20.1.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bdr8wmyjg1bna91vknlzms4i2i0k0mr7-pluma-1.20.1.drv' failed
```
