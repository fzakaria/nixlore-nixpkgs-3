From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.93.1.1 -> 3.93.1.14
Date: Fri, 11 May 2018 17:44:30 +0000
Message-ID: <40370.c388435416@nixpkgs.nixlore.dev>
In-Reply-To: <40370@nixpkgs.nixlore.dev>
References: <40370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40370#issuecomment-388435416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40370&attempt_id=79201398-2b38-4956-9fc1-2cc3658c8708)

Attempted: adapta-gtk-theme

Partial log (click to expand)
```
cannot build derivation '/nix/store/l9ks7xcyfiy3yiym85ygprzm70k58ll7-gnome-settings-daemon-3.28.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kybnxc6zli0j1b5ipfw47xpf8z7926nm-mutter-3.28.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r4b5z7716bkp8ghj31askinblvdywcb6-network-manager-applet-1.8.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cv1qnafm8qkh3sparkv912bsj8cb28bc-webkitgtk-2.20.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0lnpl1kilcimdzv1zq0a64fk773npjpv-gnome-online-accounts-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/avsnl6w48bm9hicwkqvqm9w77wmjnmis-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fi0qn226jn2hp4ijkif01qy8qnvgxlny-evolution-data-server-3.28.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6696760vngg2gws869i58r33p8j1wksp-gnome-shell-3.28.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/5jhd9qra97n0gk0rdl49i8mg86rykps0-adapta-gtk-theme-3.93.1.14.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5jhd9qra97n0gk0rdl49i8mg86rykps0-adapta-gtk-theme-3.93.1.14.drv' failed
```
