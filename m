From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.tracker update
Date: Sat, 30 Jun 2018 01:55:02 +0000
Message-ID: <42797.c401509709@nixpkgs.nixlore.dev>
In-Reply-To: <42797@nixpkgs.nixlore.dev>
References: <42797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42797#issuecomment-401509709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42797&attempt_id=0e5b2800-2c34-4019-be79-356855e256eb)

Attempted: gnome3.tracker, gnome3.tracker-miners

Partial log (click to expand)
```
cannot build derivation '/nix/store/9ws83nbd11cmzj9r8h0j0zykixlc9bm2-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q49qwn7lrpmyp3zvca50mn08gkc2pnm2-geoclue-2.4.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h6x0kdf6262aw2mk245n02gp68gwhccp-tracker-2.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fnaqjncwb01g8slp4i7kr3xzm4wi8cc7-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7ysq3i94m9abg6ck12hw5jc3vrqhv7dh-webkitgtk-2.20.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lrczb21644l91mgwcx53cgi3vlawax6a-gnome-online-accounts-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4mmxjkiwm8lxddnkw4y8j89lfil3ckva-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p3bsbs86x6hj4pln31122zq0q6xkfi8f-evolution-data-server-3.28.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qngl0ggibwy6iyi463awx17x0zpvs1wh-tracker-miners-2.0.5.drv': 4 dependencies couldn't be built
error: build of '/nix/store/h6x0kdf6262aw2mk245n02gp68gwhccp-tracker-2.0.4.drv', '/nix/store/qngl0ggibwy6iyi463awx17x0zpvs1wh-tracker-miners-2.0.5.drv' failed
```
