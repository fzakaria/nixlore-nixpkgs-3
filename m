From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 06:41:52 +0000
Message-ID: <37915.c385229783@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385229783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=76345319-93ab-4619-944b-a5c76c6a5e21)

Attempted: gdk_pixbuf, gegl_0_4, gimp, gimpPlugins.lqrPlugin, gimpPlugins.ufraw, gmic, mypaint-brushes, ufraw

Partial log (click to expand)
```
cannot build derivation '/nix/store/pn4pqn96v92xpm06fhxxndcv8ygyqi3b-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gxi4xy34kg1jrw88dnbi7wxp8bvac2mk-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d7xib75lsjqw28j4c8bwgxig4kj6gbwg-gegl-0.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p420xljm8krg3zh8hspvdnsijc667vyw-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/89ix1chdp2q1vaxxwgs7pf7j6k0mfvmk-libwmf-0.2.8.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z7zl95apfffl99ks4z394mdjwy5r0rm4-gimp-2.10.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g759rysx4y5zhy2kh8hh748gfxpvdhr4-gmic-2.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m2id66wl7g8sz849zmnnbjb02wcz33zs-lqr-plugin-0.6.1-gimp-2.10.0-plugin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/54firkfqari285m61zidjax5zsnjw1jm-ufraw-0.22.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/54firkfqari285m61zidjax5zsnjw1jm-ufraw-0.22.drv', '/nix/store/d7xib75lsjqw28j4c8bwgxig4kj6gbwg-gegl-0.4.0.drv', '/nix/store/g759rysx4y5zhy2kh8hh748gfxpvdhr4-gmic-2.2.2.drv', '/nix/store/m2id66wl7g8sz849zmnnbjb02wcz33zs-lqr-plugin-0.6.1-gimp-2.10.0-plugin.drv', '/nix/store/z7zl95apfffl99ks4z394mdjwy5r0rm4-gimp-2.10.0.drv' failed
```
