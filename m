From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-gtk: fix usb redirection
Date: Tue, 20 Feb 2018 13:20:54 +0000
Message-ID: <35214.c366975133@nixpkgs.nixlore.dev>
In-Reply-To: <35214@nixpkgs.nixlore.dev>
References: <35214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35214#issuecomment-366975133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35214&attempt_id=6878c810-76cf-4c3f-aee9-2500bebd99ff)

Partial log (click to expand)
```
shrinking /nix/store/vdnnyc8q2g6h0a9qzayy8x4746amnl9c-spice-gtk-0.34/bin/spice-client-glib-usb-acl-helper
shrinking /nix/store/vdnnyc8q2g6h0a9qzayy8x4746amnl9c-spice-gtk-0.34/lib/libspice-client-gtk-3.0.so.5.0.0
shrinking /nix/store/vdnnyc8q2g6h0a9qzayy8x4746amnl9c-spice-gtk-0.34/lib/libspice-client-glib-2.0.so.8.6.0
shrinking /nix/store/vdnnyc8q2g6h0a9qzayy8x4746amnl9c-spice-gtk-0.34/lib/libspice-controller.so.0.0.0
gzipping man pages under /nix/store/vdnnyc8q2g6h0a9qzayy8x4746amnl9c-spice-gtk-0.34/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vdnnyc8q2g6h0a9qzayy8x4746amnl9c-spice-gtk-0.34/lib  /nix/store/vdnnyc8q2g6h0a9qzayy8x4746amnl9c-spice-gtk-0.34/bin
patching script interpreter paths in /nix/store/vdnnyc8q2g6h0a9qzayy8x4746amnl9c-spice-gtk-0.34
checking for references to /build in /nix/store/vdnnyc8q2g6h0a9qzayy8x4746amnl9c-spice-gtk-0.34...
/nix/store/vdnnyc8q2g6h0a9qzayy8x4746amnl9c-spice-gtk-0.34
```
