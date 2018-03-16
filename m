From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: fix symlink errors, add withPolkit option
Date: Fri, 16 Mar 2018 18:08:22 +0000
Message-ID: <37184.c373798714@nixpkgs.nixlore.dev>
In-Reply-To: <37184@nixpkgs.nixlore.dev>
References: <37184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37184#issuecomment-373798714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37184&attempt_id=0c910575-d2f3-4324-87da-bc98cc37d0aa)

Attempted: spice-gtk

Partial log (click to expand)
```
shrinking /nix/store/hliq31kvhkgigbc9i62ld6wizmskhxww-spice-gtk-0.34/bin/spicy-stats
shrinking /nix/store/hliq31kvhkgigbc9i62ld6wizmskhxww-spice-gtk-0.34/bin/spicy-screenshot
shrinking /nix/store/hliq31kvhkgigbc9i62ld6wizmskhxww-spice-gtk-0.34/lib/libspice-controller.so.0.0.0
shrinking /nix/store/hliq31kvhkgigbc9i62ld6wizmskhxww-spice-gtk-0.34/lib/libspice-client-gtk-3.0.so.5.0.0
shrinking /nix/store/hliq31kvhkgigbc9i62ld6wizmskhxww-spice-gtk-0.34/lib/libspice-client-glib-2.0.so.8.6.0
gzipping man pages under /nix/store/hliq31kvhkgigbc9i62ld6wizmskhxww-spice-gtk-0.34/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hliq31kvhkgigbc9i62ld6wizmskhxww-spice-gtk-0.34/lib  /nix/store/hliq31kvhkgigbc9i62ld6wizmskhxww-spice-gtk-0.34/bin 
patching script interpreter paths in /nix/store/hliq31kvhkgigbc9i62ld6wizmskhxww-spice-gtk-0.34
checking for references to /tmp/nix-build-spice-gtk-0.34.drv-0 in /nix/store/hliq31kvhkgigbc9i62ld6wizmskhxww-spice-gtk-0.34...
```
