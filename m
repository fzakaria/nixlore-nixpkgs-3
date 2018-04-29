From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 14:21:18 +0000
Message-ID: <37915.c385255049@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385255049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=b8be9059-7998-4d99-be44-098cb6b00941)

Attempted: gdk_pixbuf, gegl_0_4, gimp, gimp-with-plugins, gimpPlugins.lqrPlugin, gmic, mypaint-brushes, ufraw

The following builds were skipped because they don't evaluate on aarch64-linux: gimpPlugins.focusblur, gimpPlugins.texturize

Partial log (click to expand)
```
cannot build derivation '/nix/store/nbknx8393yv3g0fg22wl8bgi7rhh7v3d-gap-2.6.0-gimp-2.10.0-plugin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8di537g07kc9cz8p9kag7dc1d4h7r9xl-gimplensfun-0.2.4-gimp-2.10.0-plugin.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6wmbdzsf9zdnakk3n14qpnjp9i3xx0my-gmic-2.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cmv70q07wl6ah6z4lv72ic6i3rf1id0m-lqr-plugin-0.6.1-gimp-2.10.0-plugin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ddhsxddviggx9b9r0ryffx0i63bl3nwm-resynthesizer-0.16-gimp-2.10.0-plugin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1xsdq24zig3rjkz5wafb8cc90cb71yky-resynthesizer-2.0.1-gimp-2.10.0-plugin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b36chfsvvz0x96p8pf2ivq9wa04qsgym-ufraw-0.22.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lkf12wjqxfvvqh0s6jw8flmh2m2zvr43-wavelet-sharpen-0.1.2-gimp-2.10.0-plugin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v5z45s9rsyn2dxxs16mcx2b3gf20mk7k-gimp-with-plugins-2.10.0.drv': 12 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6wmbdzsf9zdnakk3n14qpnjp9i3xx0my-gmic-2.2.2.drv', '/nix/store/9pf0ld7sh87ki5z05dhk4ic99g0hywxn-gimp-2.10.0.drv', '/nix/store/b36chfsvvz0x96p8pf2ivq9wa04qsgym-ufraw-0.22.drv', '/nix/store/cmv70q07wl6ah6z4lv72ic6i3rf1id0m-lqr-plugin-0.6.1-gimp-2.10.0-plugin.drv', '/nix/store/v5z45s9rsyn2dxxs16mcx2b3gf20mk7k-gimp-with-plugins-2.10.0.drv' failed
```
