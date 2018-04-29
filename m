From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 07:36:04 +0000
Message-ID: <37915.c385232306@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385232306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=c2fe59ac-0b01-43f7-bb7f-4e3623b816c3)

Attempted: gdk_pixbuf, gegl_0_4, gimp, gimpPlugins.lqrPlugin, gmic, mypaint-brushes, ufraw

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/aghxrzss1q9s3z2qya9lrd2lyb4kdzg3-gmic-2.2.2-gimpPlugin/lib
patching script interpreter paths in /nix/store/aghxrzss1q9s3z2qya9lrd2lyb4kdzg3-gmic-2.2.2-gimpPlugin
checking for references to /build in /nix/store/aghxrzss1q9s3z2qya9lrd2lyb4kdzg3-gmic-2.2.2-gimpPlugin...
/nix/store/fs32hdcj3rqnkyv60q3zj4dxg67wwa39-gdk-pixbuf-2.36.7
/nix/store/71lv2sqsprg112m2232k9dbmdlsrkzrd-gegl-0.4.0
/nix/store/qaq9242i46kmvny1sx2nvryxazzpypbw-gimp-2.10.0
/nix/store/m2zyi3xb91rp8wvx0q6z59v32nm8p9xp-lqr-plugin-0.6.1-gimp-2.10.0-plugin
/nix/store/2pafxj4x2ayxpqcidhcx33sw8prcbbcs-gmic-2.2.2
/nix/store/d2wyjn2g58vj99xfz48414yb38gnag5z-mypaint-brushes-1.3.0
/nix/store/h7x0ii726vl6ffs0gbjxq32q0qd058wl-ufraw-0.22
```
