From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.tracker update
Date: Sat, 30 Jun 2018 02:01:27 +0000
Message-ID: <42797.c401510020@nixpkgs.nixlore.dev>
In-Reply-To: <42797@nixpkgs.nixlore.dev>
References: <42797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42797#issuecomment-401510020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42797&attempt_id=b65a91e9-d2be-4497-b788-977c82cc27d1)

Attempted: gnome3.tracker, gnome3.tracker-miners

Partial log (click to expand)
```
cannot build derivation '/nix/store/xnn3bpva76rrxl7sdnapnv2fhsr67way-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lv17nzlin6mgji7gndp68rz33yszvwfv-geoclue-2.4.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g7cd2rscb53hqxz4ybfxmiwxvaw61iq3-tracker-2.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dbdjmxp952b0im7pf4p5fianrw2gjf6p-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fi8x595rd4gdhzv0700qci8pndsjl7i2-webkitgtk-2.20.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w446125jdrxln3p2pv9crj8z255md6lj-gnome-online-accounts-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bg96azm56k9x6prz3y30qim4kwpiymyq-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8hvjc0m7l7hzdzxwicm28yq1jrnshdwj-evolution-data-server-3.28.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/73zxfv03fj9h551l6nx5483dfk6l4pzq-tracker-miners-2.0.5.drv': 4 dependencies couldn't be built
error: build of '/nix/store/73zxfv03fj9h551l6nx5483dfk6l4pzq-tracker-miners-2.0.5.drv', '/nix/store/g7cd2rscb53hqxz4ybfxmiwxvaw61iq3-tracker-2.0.4.drv' failed
```
