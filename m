From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 03:43:10 +0000
Message-ID: <37915.c385223389@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385223389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=36957557-e305-4c35-8fcf-af9e5665598b)

Attempted: gdk_pixbuf, gegl_0_4, gimp, gimpPlugins.lqrPlugin, gimpPlugins.ufraw, mypaint-brushes, ufraw

Partial log (click to expand)
```
/nix/store/71lv2sqsprg112m2232k9dbmdlsrkzrd-gegl-0.4.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
/nix/store/zd6schw9zdd9rpm6m32w08y4d5ihf2fb-gimp-2.10.0
stripping (with command strip and flags -S) in /nix/store/c94cznclsccrv2gbza6vi3la5fjzgx73-ufraw-0.22-gimpPlugin/lib
/nix/store/0xafi66zigx25gs88in1j2hq3chhryhz-lqr-plugin-0.6.1-gimp-2.10.0-plugin
patching script interpreter paths in /nix/store/c94cznclsccrv2gbza6vi3la5fjzgx73-ufraw-0.22-gimpPlugin
/nix/store/c94cznclsccrv2gbza6vi3la5fjzgx73-ufraw-0.22-gimpPlugin
checking for references to /build in /nix/store/c94cznclsccrv2gbza6vi3la5fjzgx73-ufraw-0.22-gimpPlugin...
/nix/store/d2wyjn2g58vj99xfz48414yb38gnag5z-mypaint-brushes-1.3.0
/nix/store/8ky93jprirzxsf9r612r46i2mydsmd32-ufraw-0.22
```
