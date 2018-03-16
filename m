From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: fix symlink errors, add withPolkit option
Date: Fri, 16 Mar 2018 18:14:54 +0000
Message-ID: <37184.c373800606@nixpkgs.nixlore.dev>
In-Reply-To: <37184@nixpkgs.nixlore.dev>
References: <37184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37184#issuecomment-373800606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37184&attempt_id=60c517ff-4f3b-4e73-8a43-524428fdd22a)

Attempted: spice-gtk

Partial log (click to expand)
```
shrinking /nix/store/w9y0y6gmcyx7svi76l2y6lz2f62wqaac-spice-gtk-0.34/bin/spice-client-glib-usb-acl-helper
shrinking /nix/store/w9y0y6gmcyx7svi76l2y6lz2f62wqaac-spice-gtk-0.34/lib/libspice-client-gtk-3.0.so.5.0.0
shrinking /nix/store/w9y0y6gmcyx7svi76l2y6lz2f62wqaac-spice-gtk-0.34/lib/libspice-client-glib-2.0.so.8.6.0
shrinking /nix/store/w9y0y6gmcyx7svi76l2y6lz2f62wqaac-spice-gtk-0.34/lib/libspice-controller.so.0.0.0
gzipping man pages under /nix/store/w9y0y6gmcyx7svi76l2y6lz2f62wqaac-spice-gtk-0.34/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w9y0y6gmcyx7svi76l2y6lz2f62wqaac-spice-gtk-0.34/lib  /nix/store/w9y0y6gmcyx7svi76l2y6lz2f62wqaac-spice-gtk-0.34/bin
patching script interpreter paths in /nix/store/w9y0y6gmcyx7svi76l2y6lz2f62wqaac-spice-gtk-0.34
checking for references to /build in /nix/store/w9y0y6gmcyx7svi76l2y6lz2f62wqaac-spice-gtk-0.34...
/nix/store/w9y0y6gmcyx7svi76l2y6lz2f62wqaac-spice-gtk-0.34
```
