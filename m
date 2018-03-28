From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome3 update
Date: Wed, 28 Mar 2018 15:39:44 +0000
Message-ID: <38001.c376933021@nixpkgs.nixlore.dev>
In-Reply-To: <38001@nixpkgs.nixlore.dev>
References: <38001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38001#issuecomment-376933021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38001&attempt_id=e1db85d3-2462-49a4-aadc-0c7dd89714cf)

Attempted: evince, gnome3.gnome-keyring, gnome3.gnome-themes-extra, gnome3.gpaste, gnome3.libgnome-games-support, gnome3.libgweather, orca, shotwell

Partial log (click to expand)
```
shrinking /nix/store/k5n75gi19qvg62isr0wm1a908iixh5xs-mutter-3.28.0/lib/mutter/libmutter-cogl-pango-2.so
shrinking /nix/store/k5n75gi19qvg62isr0wm1a908iixh5xs-mutter-3.28.0/lib/mutter/libmutter-cogl-path-2.so
shrinking /nix/store/k5n75gi19qvg62isr0wm1a908iixh5xs-mutter-3.28.0/lib/mutter/libmutter-cogl-2.so
gzipping man pages under /nix/store/k5n75gi19qvg62isr0wm1a908iixh5xs-mutter-3.28.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5n75gi19qvg62isr0wm1a908iixh5xs-mutter-3.28.0/lib  /nix/store/k5n75gi19qvg62isr0wm1a908iixh5xs-mutter-3.28.0/libexec  /nix/store/k5n75gi19qvg62isr0wm1a908iixh5xs-mutter-3.28.0/bin
patching script interpreter paths in /nix/store/k5n75gi19qvg62isr0wm1a908iixh5xs-mutter-3.28.0
checking for references to /build in /nix/store/k5n75gi19qvg62isr0wm1a908iixh5xs-mutter-3.28.0...
cannot build derivation '/nix/store/4dsvjvghq8p26c22iwm9qk855kfca7dc-gpaste-3.28.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4dsvjvghq8p26c22iwm9qk855kfca7dc-gpaste-3.28.1.drv', '/nix/store/d4v83l6m0v49asffrjrfvjkhq55m51hv-orca-3.28.0.drv', '/nix/store/zxgmqsy9b78fi3ac4jrkmpmljrnmi49a-shotwell-0.28.1.drv' failed
```
