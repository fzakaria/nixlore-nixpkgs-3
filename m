From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: fix non-deterministic build failure
Date: Tue, 03 Apr 2018 16:22:49 +0000
Message-ID: <38392.c378309650@nixpkgs.nixlore.dev>
In-Reply-To: <38392@nixpkgs.nixlore.dev>
References: <38392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38392#issuecomment-378309650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38392&attempt_id=50131d83-6291-4d1b-97c5-1943d22055ea)

Attempted: gvfs, gnome3.gvfs

Partial log (click to expand)
```
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p6pqwgvm80zsrxbyzpfcyk500f0lfvq5-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0hjhsl89xb2yh8m4w00jk2jg1kbqhjzs-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dzg18pavbjmd8fw20csmllyamfp25zgn-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lpz5a3686z1gq4n9qrip73k7s7x6pqzy-webkitgtk-2.20.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/abyss2ccxnhvazr29393vphkhpcq2x11-gnome-online-accounts-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pgxv5hsgdra7x3l664bg77rbb5h6vgxa-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/50drf5cck509891y104lds5i0prg9cfv-gvfs-1.36.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/50drf5cck509891y104lds5i0prg9cfv-gvfs-1.36.0.drv' failed
```
