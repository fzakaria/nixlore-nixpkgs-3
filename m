From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: init at 2.5.5
Date: Sat, 07 Apr 2018 12:44:32 +0000
Message-ID: <38546.c379466774@nixpkgs.nixlore.dev>
In-Reply-To: <38546@nixpkgs.nixlore.dev>
References: <38546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38546#issuecomment-379466774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38546&attempt_id=001b2cd1-ea59-4f98-b426-c76ac0783f1a)

Attempted: balsa

Partial log (click to expand)
```
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rpv26h81h6ypjjwg1czrcinj80kbdilx-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0hjhsl89xb2yh8m4w00jk2jg1kbqhjzs-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dzg18pavbjmd8fw20csmllyamfp25zgn-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rcl6jipziqgbj1qx6sd88p8qlhljpjx3-webkitgtk-2.20.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lmg1k8bkrbx6f7vs1i18bsp2300jj6kc-balsa-2.5.5.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lmg1k8bkrbx6f7vs1i18bsp2300jj6kc-balsa-2.5.5.drv' failed
```
