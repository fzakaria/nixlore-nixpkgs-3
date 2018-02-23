From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: install pkg_config files on darwin
Date: Fri, 23 Feb 2018 23:17:04 +0000
Message-ID: <35349.c368166541@nixpkgs.nixlore.dev>
In-Reply-To: <35349@nixpkgs.nixlore.dev>
References: <35349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35349#issuecomment-368166541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35349&attempt_id=e74a8dfd-b271-473c-8564-2e5717a667ff)

Partial log (click to expand)
```
cannot build derivation '/nix/store/817m9q8l0nfl0ynvqwxm582xdy3zzdpi-apple-framework-AGL.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/hl0q477drr3zw72vmf0yi9mhxn1m9vqh-apple-framework-AudioUnit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rz9lycclv9q2pzhc5firmcza44n7lvkh-cairo-1.14.10.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/n33ig653qgc66jp8kx52m1j0x0z0hvca-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/7gjmzf1xgnbijyis25qw4ww40w09j7rz-harfbuzz-1.7.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/k6hf6xw79hry4rw8br6xxib28ax1rccc-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/qvmykqg4lg392473hla3vd243q53ngax-harfbuzz-icu-1.7.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/zjwr1i6rd900k371bi3q5j1nzychjhg5-apple-framework-Cocoa.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/yhaq6rnbd30y70giwawyz0ys477nhwwv-qtbase-5.10.0.drv': 42 dependencies couldn't be built
error: build of '/nix/store/yhaq6rnbd30y70giwawyz0ys477nhwwv-qtbase-5.10.0.drv' failed
```
