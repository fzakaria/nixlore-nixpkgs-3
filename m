From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 21:43:34 +0000
Message-ID: <41009.c392195267@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-392195267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=5f4d4953-f5a4-4c1a-9a70-da9b8e409d96)

Attempted: gimp, yuicompressor

The following builds were skipped because they don't evaluate on x86_64-darwin: atlassian-cli, okteta, renoise, simgrid

Partial log (click to expand)
```
cannot build derivation '/nix/store/g97hj7j9ww77yzi3n8njjbj8d9h8y6hg-gtk+3-3.22.29.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/gssgcir2fawsy54w070ih42jx3bfv0i2-libgsf-1.14.42.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/qbam84clwxh0bgyikjzci6jrv9mymnpx-gtk-mac-integration-2.0.8.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/sbx533sv29zr1n2x9sl0fkz7cxs3pifr-librsvg-2.42.4.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/dl90c403h4dphfgrn6fpgc5gxndv7hzs-python2.7-pygtk-2.24.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/mm7ylnryqh8q18j0axf6ldpgqvxphq8n-gegl-0.4.2.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/bih23gfh8hm1r86kbd3c277fbbkk8ra5-imagemagick-6.9.9-34.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/mmy3szw9936d6y70p22dgiriq29m6ips-libwmf-0.2.8.4.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/jcqa531sqxwcnlpbr8xxx5darz5ypsfa-gimp-2.10.2.drv': 45 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9klbafc7hzwy7fm4lknhdbcl4zcgzhg4-yuicompressor-2.4.8.drv', '/nix/store/jcqa531sqxwcnlpbr8xxx5darz5ypsfa-gimp-2.10.2.drv' failed
```
