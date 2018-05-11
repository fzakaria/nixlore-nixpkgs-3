From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.93.1.1 -> 3.93.1.14
Date: Fri, 11 May 2018 17:49:15 +0000
Message-ID: <40370.c388436760@nixpkgs.nixlore.dev>
In-Reply-To: <40370@nixpkgs.nixlore.dev>
References: <40370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40370#issuecomment-388436760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40370&attempt_id=5fac7af5-f83e-45e4-9634-ada2b25cda2c)

Attempted: adapta-gtk-theme

Partial log (click to expand)
```
cannot build derivation '/nix/store/skrhxq54yh2xv1fwigzffiwjqvrjx1lz-gnome-settings-daemon-3.28.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/igaybhlckja3q6y7924g8h99yc3g9868-mutter-3.28.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5znca5rvr73wng53yh2vxy8i0kr9fqrc-network-manager-applet-1.8.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ymcdfqgnww8hkyq95yxz6i981rdwyrsb-webkitgtk-2.20.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gx2aj04zjqy1apzvhn69znfnjnkn1dmx-gnome-online-accounts-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ywcs88vkdacsm7nipylibd3sl8ls7q1g-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/76plhs4p5610zbw0d176n658b7d00daa-evolution-data-server-3.28.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nxhvv1szgxkbidlzrcblranayncfkgzd-gnome-shell-3.28.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/b07cxdrqbr50paw4zcqp51dl20vy8mxg-adapta-gtk-theme-3.93.1.14.drv': 3 dependencies couldn't be built
error: build of '/nix/store/b07cxdrqbr50paw4zcqp51dl20vy8mxg-adapta-gtk-theme-3.93.1.14.drv' failed
```
