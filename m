From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 06:41:47 +0000
Message-ID: <37915.c385229780@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385229780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=0fad072b-9077-4e7c-91f4-a02bde301dd0)

Attempted: gdk_pixbuf, gegl_0_4, gimp, gimpPlugins.lqrPlugin, gimpPlugins.ufraw, mypaint-brushes, ufraw

Partial log (click to expand)
```
shrinking /nix/store/v98c1fmdbq89xwhcymnff57ck2ngd6cd-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v98c1fmdbq89xwhcymnff57ck2ngd6cd-glib-networking-2.56.0/lib  /nix/store/v98c1fmdbq89xwhcymnff57ck2ngd6cd-glib-networking-2.56.0/libexec
patching script interpreter paths in /nix/store/v98c1fmdbq89xwhcymnff57ck2ngd6cd-glib-networking-2.56.0
checking for references to /build in /nix/store/v98c1fmdbq89xwhcymnff57ck2ngd6cd-glib-networking-2.56.0...
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
cannot build derivation '/nix/store/z7zl95apfffl99ks4z394mdjwy5r0rm4-gimp-2.10.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/m2id66wl7g8sz849zmnnbjb02wcz33zs-lqr-plugin-0.6.1-gimp-2.10.0-plugin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/54firkfqari285m61zidjax5zsnjw1jm-ufraw-0.22.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/54firkfqari285m61zidjax5zsnjw1jm-ufraw-0.22.drv', '/nix/store/d7xib75lsjqw28j4c8bwgxig4kj6gbwg-gegl-0.4.0.drv', '/nix/store/m2id66wl7g8sz849zmnnbjb02wcz33zs-lqr-plugin-0.6.1-gimp-2.10.0-plugin.drv', '/nix/store/z7zl95apfffl99ks4z394mdjwy5r0rm4-gimp-2.10.0.drv' failed
```
