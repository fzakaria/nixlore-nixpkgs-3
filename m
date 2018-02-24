From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 24 Feb 2018 05:17:15 +0000
Message-ID: <33459.c368201232@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#issuecomment-368201232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33459&attempt_id=6a0e713d-204f-4ca9-9ad8-f9309e935400)

Partial log (click to expand)
```
shrinking /nix/store/jvjfij2hsq7q7g9n1la7rf3031s2s81a-glib-networking-2.54.1/lib/gio/modules/libgiognutls.so
shrinking /nix/store/jvjfij2hsq7q7g9n1la7rf3031s2s81a-glib-networking-2.54.1/lib/gio/modules/libgiognomeproxy.so
shrinking /nix/store/jvjfij2hsq7q7g9n1la7rf3031s2s81a-glib-networking-2.54.1/lib/gio/modules/libgiolibproxy.so
shrinking /nix/store/jvjfij2hsq7q7g9n1la7rf3031s2s81a-glib-networking-2.54.1/libexec/glib-pacrunner
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvjfij2hsq7q7g9n1la7rf3031s2s81a-glib-networking-2.54.1/lib  /nix/store/jvjfij2hsq7q7g9n1la7rf3031s2s81a-glib-networking-2.54.1/libexec
patching script interpreter paths in /nix/store/jvjfij2hsq7q7g9n1la7rf3031s2s81a-glib-networking-2.54.1
checking for references to /build in /nix/store/jvjfij2hsq7q7g9n1la7rf3031s2s81a-glib-networking-2.54.1...
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
/nix/store/jvjfij2hsq7q7g9n1la7rf3031s2s81a-glib-networking-2.54.1
```
