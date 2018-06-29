From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Fri, 29 Jun 2018 12:58:41 +0000
Message-ID: <42762.c401346658@nixpkgs.nixlore.dev>
In-Reply-To: <42762@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#issuecomment-401346658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42762&attempt_id=8b50e71c-92b4-43a8-8e8f-b0a1770a13b6)

Attempted: gnome3.california, libical

Partial log (click to expand)
```
cannot build derivation '/nix/store/qbyqfkzff2q4m5d9pakrig7md9safd48-network-manager-1.10.6.drv': 38 dependencies couldn't be built
cannot build derivation '/nix/store/wrjs6lnbwgs8dhwa7xhw8nv8f6c9c6m8-libproxy-0.4.15.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/78zvzj9zjflg6a09svz48bii7fav9q4l-glib-networking-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/m9ysbndbi3b9dw3agk08q90z12c8sa6q-geoclue-2.4.8.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/wlyg277y1imqyfj47rbnaf0a1mb7cxvi-webkitgtk-2.20.3.drv': 42 dependencies couldn't be built
cannot build derivation '/nix/store/rbnl996ckkm05lj2pycp5nvznhfysw53-gnome-online-accounts-3.28.0.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/wlxl6lw5spkk30pjs16w2axahvnpa6p8-libgdata-0.17.9.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/4kcm38jd07q6m2ww41a3a40bsy3ivd0s-evolution-data-server-3.28.3.drv': 34 dependencies couldn't be built
cannot build derivation '/nix/store/ybakygb2p9cisbsxvc0wdi2irv27lr1d-california-0.4.0.drv': 19 dependencies couldn't be built
error: build of '/nix/store/mmbkk7y22dahimvlfdhm0fx3z4w4k684-libical-3.0.3.drv', '/nix/store/ybakygb2p9cisbsxvc0wdi2irv27lr1d-california-0.4.0.drv' failed
```
