From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termonad: Add wrapper
Date: Tue, 20 Nov 2018 02:24:12 +0000
Message-ID: <50810.c440113727@nixpkgs.nixlore.dev>
In-Reply-To: <50810@nixpkgs.nixlore.dev>
References: <50810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50810#issuecomment-440113727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50810&attempt_id=075076da-3731-4e4e-97c6-31825b802bda)

Attempted: termonad

Partial log (click to expand)
```
cannot build derivation '/nix/store/4m29hcw70mmgi2i1dj0a833xaainayyx-gi-gio-2.0.18.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gc0j1p3ipnhzri9b41s6p3ag29rywq5l-gi-pango-1.0.16.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/0wk8j5climq3l3b36vg8ik38wz11bnpp-gi-gdkpixbuf-2.0.16.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/bcrvqzgmf0zcf2sbcgb0kswdnxrz0pzs-gi-gdk-3.0.16.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/rd2daq6sm2hcq7vmc4l66kacs1ww7vsx-gi-gtk-3.0.26.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/87viqhysg1y6bc0ykifqsyqdnzhdafbw-gi-vte-2.91.19.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/5pji4289r9z2fd3g2b04b7rfbj74py7d-termonad-1.0.0.0.drv': 25 dependencies couldn't be built
cannot build derivation '/nix/store/sdm6j3xqahzhfp0y0nd9k4a75kxrgc87-ghc-8.4.4-with-packages.drv': 116 dependencies couldn't be built
cannot build derivation '/nix/store/gcrgqm22n24yargfhn9r021dwfwm00kz-termonad-with-packages-8.4.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gcrgqm22n24yargfhn9r021dwfwm00kz-termonad-with-packages-8.4.4.drv' failed
```
