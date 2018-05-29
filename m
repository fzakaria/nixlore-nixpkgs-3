From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix gnome urls
Date: Tue, 29 May 2018 10:44:43 +0000
Message-ID: <41198.c392733448@nixpkgs.nixlore.dev>
In-Reply-To: <41198@nixpkgs.nixlore.dev>
References: <41198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41198#issuecomment-392733448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41198&attempt_id=f599907c-ff13-4e76-a105-fb007b1bf385)

Attempted: dia, glib-networking, gnome-desktop-testing, gnome2.gtksourceview, gnome2.vte, gnome3.libcroco, gnome3.nemiver, libhttpseverywhere, planner

Partial log (click to expand)
```
shrinking /nix/store/dxn3fqly1g7a3kx178w78cdjidmkwzws-glib-networking-2.56.0/libexec/glib-pacrunner
shrinking /nix/store/dxn3fqly1g7a3kx178w78cdjidmkwzws-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so
shrinking /nix/store/dxn3fqly1g7a3kx178w78cdjidmkwzws-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so
shrinking /nix/store/dxn3fqly1g7a3kx178w78cdjidmkwzws-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dxn3fqly1g7a3kx178w78cdjidmkwzws-glib-networking-2.56.0/lib  /nix/store/dxn3fqly1g7a3kx178w78cdjidmkwzws-glib-networking-2.56.0/libexec
patching script interpreter paths in /nix/store/dxn3fqly1g7a3kx178w78cdjidmkwzws-glib-networking-2.56.0
checking for references to /build in /nix/store/dxn3fqly1g7a3kx178w78cdjidmkwzws-glib-networking-2.56.0...
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
[31;1merror:[0m build of '/nix/store/d9a7mrbwl58mciny81i4vhsbdnglnmrl-nemiver-0.9.6.drv' failed
```
