From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clutter-gst: 3.0.24 -> 3.0.26
Date: Wed, 14 Mar 2018 09:11:18 +0000
Message-ID: <36970.c372951970@nixpkgs.nixlore.dev>
In-Reply-To: <36970@nixpkgs.nixlore.dev>
References: <36970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36970#issuecomment-372951970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36970&attempt_id=35e1b4a9-c2ad-4a16-a4d9-1938c06eb255)

Attempted: clutter-gst

Partial log (click to expand)
```
Removing /nix/store/xg7fmaiimvsi00401jrh7qp69caj94kl-clutter-gst-3.0.26/share/gtk-doc
rmdir: failed to remove '/nix/store/xg7fmaiimvsi00401jrh7qp69caj94kl-clutter-gst-3.0.26/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/xg7fmaiimvsi00401jrh7qp69caj94kl-clutter-gst-3.0.26
shrinking /nix/store/xg7fmaiimvsi00401jrh7qp69caj94kl-clutter-gst-3.0.26/lib/gstreamer-1.0/libcluttergst3.so
shrinking /nix/store/xg7fmaiimvsi00401jrh7qp69caj94kl-clutter-gst-3.0.26/lib/libclutter-gst-3.0.so.0.26.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xg7fmaiimvsi00401jrh7qp69caj94kl-clutter-gst-3.0.26/lib
patching script interpreter paths in /nix/store/xg7fmaiimvsi00401jrh7qp69caj94kl-clutter-gst-3.0.26
checking for references to /build in /nix/store/xg7fmaiimvsi00401jrh7qp69caj94kl-clutter-gst-3.0.26...
/nix/store/xg7fmaiimvsi00401jrh7qp69caj94kl-clutter-gst-3.0.26
```
