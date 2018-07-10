From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Drop gnome3.gconf
Date: Tue, 10 Jul 2018 11:04:19 +0000
Message-ID: <43268.c403784927@nixpkgs.nixlore.dev>
In-Reply-To: <43268@nixpkgs.nixlore.dev>
References: <43268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43268#issuecomment-403784927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43268&attempt_id=d1c5062c-3640-4e2b-a472-56e5e6ad143d)

Attempted: gnome2.GConf

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/nar/0vm33q693xb795ail8pfjzi2xxkgx9n90bvnpqa4gbzlcvxvrjv9.nar.xz': Error in the HTTP2 framing layer (16); retrying in 337 ms
copying path '/nix/store/bv1jclgravnqm0y68xkqs6gfjgpl2dmh-openjpeg-2.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xchnh57hqknagfn4r0nws61yjmfh73na-poppler-min-0.61.0-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/qvs4h8kx6vibidi9x0s8mwbm1s17l9ij-texlive-core-big.bin-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3xsdl0ylhwympp6r2qd0jsy2cnk82gg9-texlive-combined-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8dzwjmzx7xfam7flmkw042vklfgccxmf-dblatex-0.3.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z9m72msrsqm6i4629qr5n3lhhrhqxdag-gtk-doc-1.28.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bsk6s74s3sm19w4k21gkcnqyx816if3d-polkit-0.113.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lj1wl5jq5xpv5zr1wr5r7pswkwbxg2q3-gconf-3.2.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lj1wl5jq5xpv5zr1wr5r7pswkwbxg2q3-gconf-3.2.6.drv' failed
```
