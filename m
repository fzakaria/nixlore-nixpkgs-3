From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 09:41:35 +0000
Message-ID: <37915.c385238791@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385238791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=674149d5-355c-4968-adfe-f6d7e9c524fc)

Attempted: gdk_pixbuf, gegl_0_4, gimp, gimpPlugins.lqrPlugin, gmic, mypaint-brushes, ufraw

Partial log (click to expand)
```
cannot build derivation '/nix/store/pn4pqn96v92xpm06fhxxndcv8ygyqi3b-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gxi4xy34kg1jrw88dnbi7wxp8bvac2mk-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d7xib75lsjqw28j4c8bwgxig4kj6gbwg-gegl-0.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p420xljm8krg3zh8hspvdnsijc667vyw-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/89ix1chdp2q1vaxxwgs7pf7j6k0mfvmk-libwmf-0.2.8.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9pf0ld7sh87ki5z05dhk4ic99g0hywxn-gimp-2.10.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6wmbdzsf9zdnakk3n14qpnjp9i3xx0my-gmic-2.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cmv70q07wl6ah6z4lv72ic6i3rf1id0m-lqr-plugin-0.6.1-gimp-2.10.0-plugin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b36chfsvvz0x96p8pf2ivq9wa04qsgym-ufraw-0.22.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6wmbdzsf9zdnakk3n14qpnjp9i3xx0my-gmic-2.2.2.drv', '/nix/store/9pf0ld7sh87ki5z05dhk4ic99g0hywxn-gimp-2.10.0.drv', '/nix/store/b36chfsvvz0x96p8pf2ivq9wa04qsgym-ufraw-0.22.drv', '/nix/store/cmv70q07wl6ah6z4lv72ic6i3rf1id0m-lqr-plugin-0.6.1-gimp-2.10.0-plugin.drv', '/nix/store/d7xib75lsjqw28j4c8bwgxig4kj6gbwg-gegl-0.4.0.drv' failed
```
