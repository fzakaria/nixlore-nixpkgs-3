From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-gtk: fix usb redirection
Date: Tue, 20 Feb 2018 12:50:47 +0000
Message-ID: <35214.c366967682@nixpkgs.nixlore.dev>
In-Reply-To: <35214@nixpkgs.nixlore.dev>
References: <35214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35214#issuecomment-366967682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35214&attempt_id=a190addf-bea3-4ae5-8126-bdd294bf66f9)

Partial log (click to expand)
```
shrinking /nix/store/k30jhwrlayqb2ll1ni8kr7r1ra6bd0zn-spice-gtk-0.34/bin/spice-client-glib-usb-acl-helper
shrinking /nix/store/k30jhwrlayqb2ll1ni8kr7r1ra6bd0zn-spice-gtk-0.34/bin/spicy-screenshot
shrinking /nix/store/k30jhwrlayqb2ll1ni8kr7r1ra6bd0zn-spice-gtk-0.34/lib/libspice-controller.so.0.0.0
shrinking /nix/store/k30jhwrlayqb2ll1ni8kr7r1ra6bd0zn-spice-gtk-0.34/lib/libspice-client-gtk-3.0.so.5.0.0
shrinking /nix/store/k30jhwrlayqb2ll1ni8kr7r1ra6bd0zn-spice-gtk-0.34/lib/libspice-client-glib-2.0.so.8.6.0
gzipping man pages under /nix/store/k30jhwrlayqb2ll1ni8kr7r1ra6bd0zn-spice-gtk-0.34/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k30jhwrlayqb2ll1ni8kr7r1ra6bd0zn-spice-gtk-0.34/lib  /nix/store/k30jhwrlayqb2ll1ni8kr7r1ra6bd0zn-spice-gtk-0.34/bin 
patching script interpreter paths in /nix/store/k30jhwrlayqb2ll1ni8kr7r1ra6bd0zn-spice-gtk-0.34
checking for references to /tmp/nix-build-spice-gtk-0.34.drv-0 in /nix/store/k30jhwrlayqb2ll1ni8kr7r1ra6bd0zn-spice-gtk-0.34...
```
