From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 12:47:44 +0000
Message-ID: <37915.c385249148@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385249148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=0a0c1c8f-d6e4-4aa0-8244-c05020b9afb4)

Attempted: gdk_pixbuf, gegl_0_4, gimp, gimp-with-plugins, gimpPlugins.lqrPlugin, gmic, mypaint-brushes, ufraw

The following builds were skipped because they don't evaluate on x86_64-linux: gimpPlugins.focusblur, gimpPlugins.texturize

Partial log (click to expand)
```
checking for references to /build in /nix/store/jbqfxa0x5fsymv64iak8ayzc93zmqzs5-gap-2.6.0-gimp-2.10.0-plugin...
building '/nix/store/m82v0yrhm12vhp1fcchrg9hn1liz9s9m-gimp-with-plugins-2.10.0.drv'...
/nix/store/fs32hdcj3rqnkyv60q3zj4dxg67wwa39-gdk-pixbuf-2.36.7
/nix/store/71lv2sqsprg112m2232k9dbmdlsrkzrd-gegl-0.4.0
/nix/store/qaq9242i46kmvny1sx2nvryxazzpypbw-gimp-2.10.0
/nix/store/fmdvxaiw1nys3cxb9k2yy94ax0c0dng7-gimp-with-plugins-2.10.0
/nix/store/m2zyi3xb91rp8wvx0q6z59v32nm8p9xp-lqr-plugin-0.6.1-gimp-2.10.0-plugin
/nix/store/2pafxj4x2ayxpqcidhcx33sw8prcbbcs-gmic-2.2.2
/nix/store/d2wyjn2g58vj99xfz48414yb38gnag5z-mypaint-brushes-1.3.0
/nix/store/h7x0ii726vl6ffs0gbjxq32q0qd058wl-ufraw-0.22
```
