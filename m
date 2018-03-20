From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.lgi: 0.9.1 -> 0.9.2
Date: Tue, 20 Mar 2018 17:10:51 +0000
Message-ID: <37468.c374679851@nixpkgs.nixlore.dev>
In-Reply-To: <37468@nixpkgs.nixlore.dev>
References: <37468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37468#issuecomment-374679851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37468&attempt_id=590c8d69-d878-4348-82e1-a4e69f3e892a)

Attempted: lua51Packages.lgi

Partial log (click to expand)
```
mkdir -p /nix/store/yadahxc2ldacl2cwcyyw5isw31svqv05-lgi-0.9.2/share/lua/5.1/lgi/override
cp override/PangoCairo.lua override/GLib-Variant.lua override/Gio-DBus.lua override/GLib-Error.lua override/GObject-Value.lua override/Gst.lua override/cairo.lua override/Gdk.lua override/Gtk.lua override/GooCanvas.lua override/GObject-Closure.lua override/Gio.lua override/GObject-Object.lua override/GLib-Bytes.lua override/GLib-Markup.lua override/GObject-Type.lua override/Pango.lua override/Clutter.lua override/GLib.lua override/GLib-Timer.lua override/GLib-Source.lua /nix/store/yadahxc2ldacl2cwcyyw5isw31svqv05-lgi-0.9.2/share/lua/5.1/lgi/override
make[1]: Leaving directory '/private/tmp/nix-build-lgi-0.9.2.drv-0/source/lgi'
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yadahxc2ldacl2cwcyyw5isw31svqv05-lgi-0.9.2/lib
patching script interpreter paths in /nix/store/yadahxc2ldacl2cwcyyw5isw31svqv05-lgi-0.9.2
/nix/store/yadahxc2ldacl2cwcyyw5isw31svqv05-lgi-0.9.2
```
