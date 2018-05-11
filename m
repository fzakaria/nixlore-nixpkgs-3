From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: 0.63.0 -> 0.64.0
Date: Fri, 11 May 2018 09:00:08 +0000
Message-ID: <40327.c388305517@nixpkgs.nixlore.dev>
In-Reply-To: <40327@nixpkgs.nixlore.dev>
References: <40327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40327#issuecomment-388305517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40327&attempt_id=012f3d48-0800-45c5-8ff6-36bf2f09ea72)

Attempted: poppler_utils

Partial log (click to expand)
```
cannot build derivation '/nix/store/2rda4hyyl257jnn0sz6r06sqj61c4mcl-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/jpc0ih3siw7hl42j0vsf1m6cdssc744z-poppler-data-0.4.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gl46pr54wsldia7whpk854p6pq57na08-cairo-1.15.10.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/xrfyk0ji7b4ysa94923sk884ynxca8gz-nasm-2.13.03.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6mfxaxy2m6f3h3089vgcz05js7xglb9j-libjpeg-turbo-1.5.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gy7ibsclj22v7s0xw34as2d27wamfn5j-libtiff-4.0.9.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/n7hkmsp83lvg088n5jmc7fxmibjsaj7s-lcms2-2.9.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/q6q118yldxi7hbygqicbj4lbs1nb7m8q-openjpeg-2.3.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/cz8k780ybybx54n70mj2ks2a2q8gb1jc-poppler-utils-0.64.0.drv': 16 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/cz8k780ybybx54n70mj2ks2a2q8gb1jc-poppler-utils-0.64.0.drv' failed
```
