From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Fri, 08 Jun 2018 12:57:43 +0000
Message-ID: <41627.c395752738@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627#issuecomment-395752738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41627&attempt_id=0652c85f-d1c3-40bf-9ecf-2d5e4ae94c10)

Attempted: ibus

Partial log (click to expand)
```
cannot build derivation '/nix/store/fyhirxcdx0qr8fp23r2hg6wgjd6k556x-gtk+-2.24.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jkm8kzr36nnn7lsbsvliny9nnzc5fxja-gtk+3-3.22.30.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/6lh2nrixpfdzpsriid7fi8f2klp2i1rj-libgsf-1.14.42.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yjz4ai6nk0a02amqji2z696cnmk10add-libnotify-0.7.7.drv': 2 dependencies couldn't be built
building of '/nix/store/wzdajvsb9ha87a5y3vfr8ipyfip88jpc-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/6qxx6yqysikx04yrb2183k2z466pxqdb-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gq9pfw9gllzd8xvwi5kvm89gjz16a4xz-librsvg-2.42.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/k127j3g713zjn8wacwiqnax3dnanm20h-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7lai30gy6z5sn3wsi4snplq7c5g68i7x-ibus-1.5.17.drv': 12 dependencies couldn't be built
error: build of '/nix/store/7lai30gy6z5sn3wsi4snplq7c5g68i7x-ibus-1.5.17.drv' failed
```
