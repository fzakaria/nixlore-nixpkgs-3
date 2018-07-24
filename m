From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Tue, 24 Jul 2018 14:56:27 +0000
Message-ID: <44037.c407437138@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-407437138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44037&attempt_id=d16c65de-1c2c-4df5-8459-493311f5d791)

Attempted: networkmanagerapplet

Partial log (click to expand)
```
shrinking /nix/store/z2shb7gn1k42kr5yc8zs7094vbs48sf5-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so
shrinking /nix/store/z2shb7gn1k42kr5yc8zs7094vbs48sf5-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so
shrinking /nix/store/z2shb7gn1k42kr5yc8zs7094vbs48sf5-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2shb7gn1k42kr5yc8zs7094vbs48sf5-glib-networking-2.56.0/lib  /nix/store/z2shb7gn1k42kr5yc8zs7094vbs48sf5-glib-networking-2.56.0/libexec
patching script interpreter paths in /nix/store/z2shb7gn1k42kr5yc8zs7094vbs48sf5-glib-networking-2.56.0
checking for references to /build in /nix/store/z2shb7gn1k42kr5yc8zs7094vbs48sf5-glib-networking-2.56.0...
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
cannot build derivation '/nix/store/sc9w5cwn8wb12mqfy0ym0ds208ihm649-network-manager-applet-1.8.14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sc9w5cwn8wb12mqfy0ym0ds208ihm649-network-manager-applet-1.8.14.drv' failed
```
