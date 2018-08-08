From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.3 -> 1.12.4
Date: Wed, 08 Aug 2018 22:45:06 +0000
Message-ID: <44751.c411577335@nixpkgs.nixlore.dev>
In-Reply-To: <44751@nixpkgs.nixlore.dev>
References: <44751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44751#issuecomment-411577335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44751&attempt_id=70d16b8b-d28c-427c-9b73-ce1c326b6e56)

Attempted: liferea

Partial log (click to expand)
```
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5m8shpvrqfq182qk0xn2njmmd3gg7v0z-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y3j81m2w0m8ziyz6c0an81icgrxfxh31-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6kzs3k5w0w86skzzb7yi1ixq4hjqxqvv-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xsnskcavhrlp3bn2gjwkbwnww3bv3rg7-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fwdqxdq4nz58h7kp7bwrwf6bal5f0ajl-geoclue-2.4.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nix0qnp87lgn5z2jw2s6cyjsb2vgkyxq-libpeas-1.22.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4f7bvn9sghlxp6kzb1mjabzigcwgc8ni-webkitgtk-2.20.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ab446mlh9617cfrj2n92d7zmpndcc4cd-liferea-1.12.4.drv': 6 dependencies couldn't be built
error: build of '/nix/store/ab446mlh9617cfrj2n92d7zmpndcc4cd-liferea-1.12.4.drv' failed
```
