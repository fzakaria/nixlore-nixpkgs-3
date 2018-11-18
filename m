From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: 1.2.32 -> 1.2.32.1
Date: Sun, 18 Nov 2018 11:40:52 +0000
Message-ID: <50571.c439686362@nixpkgs.nixlore.dev>
In-Reply-To: <50571@nixpkgs.nixlore.dev>
References: <50571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50571#issuecomment-439686362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50571&attempt_id=244b079d-a5de-4d43-92d8-1efa01ec2fac)

Attempted: remmina

Partial log (click to expand)
```
cannot build derivation '/nix/store/h0v29i3cwrphyfb6y4j44k5grxnyjqd8-python2.7-pygtk-2.24.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ry0hxivqkkrlzd19lvvqkrqa75hdh2wp-ffmpeg-3.4.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cya92dxhlg6f27kd2c72xhxfax4pglz3-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rpva6kvrszf1bg8x2mn5p3pip2fy55jc-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jzn1c96d3mps5c7yzkdraqgslrfk891f-libappindicator-gtk3-12.10.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ff0mcirwlfpzhksgmd7v1a3x0akp06w6-spice-gtk-0.35.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/3smcl8p7s8r7assrh6kpfg3vdmwiq0mq-adwaita-icon-theme-3.30.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/sd1imbqyd9lg5mh0jaa0ycy2d994l6ss-freerdp-2.0.0-rc3.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/nlfyg3237x9f283gma12pjwb5s4sw1y3-remmina-1.2.32.1.drv': 15 dependencies couldn't be built
error: build of '/nix/store/nlfyg3237x9f283gma12pjwb5s4sw1y3-remmina-1.2.32.1.drv' failed
```
