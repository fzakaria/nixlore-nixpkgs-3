From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.93.0.174 -> 3.93.0.225
Date: Sun, 08 Apr 2018 06:22:03 +0000
Message-ID: <38599.c379524192@nixpkgs.nixlore.dev>
In-Reply-To: <38599@nixpkgs.nixlore.dev>
References: <38599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38599#issuecomment-379524192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38599&attempt_id=75272c59-d3d0-44fc-8fde-397db634696d)

Attempted: adapta-gtk-theme

Partial log (click to expand)
```
cannot build derivation '/nix/store/7ny7k5ql1r99xx08255g2mhm31ngmyhl-gnome-clocks-3.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zlcvagpg1ifqaphqf21cawq6n3dix97s-gnome-settings-daemon-3.28.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/11cgmqm4ywd8dv8md9nq8c99sfqx4gs3-mutter-3.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rcl6jipziqgbj1qx6sd88p8qlhljpjx3-webkitgtk-2.20.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hfjib1wnpk3qr96hxd2lkvh7lfrlr2ml-gnome-online-accounts-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5hlhnrpyf229kdwc0cx998sa6b1aynkq-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bpcfpg0rzpcm1wngqj0zhgixki5hm2k8-evolution-data-server-3.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0m5flly0wkrx6pb6p5ddrp020f73d91d-gnome-shell-3.28.0.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/28pph72i6sm0ahcmwzni14ik5vj15xnh-adapta-gtk-theme-3.93.0.225.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/28pph72i6sm0ahcmwzni14ik5vj15xnh-adapta-gtk-theme-3.93.0.225.drv' failed
```
