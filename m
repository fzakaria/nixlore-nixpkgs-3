From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sat, 22 Sep 2018 08:03:19 +0000
Message-ID: <47059.c423725880@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423725880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47059&attempt_id=1ebcec56-ba93-4dc2-b4c8-3bcd2e873934)

Attempted: gnomeExtensions.gsconnect

Partial log (click to expand)
```
Installing /build/source/build/org.gnome.Shell.Extensions.GSConnect.service to /nix/store/87bca56kdpvyz2mwhaaxd895hx2yifir-gnome-shell-gsconnect-13-alpha/share/dbus-1/services
Installing /build/source/src/nautilus-gsconnect.py to /nix/store/87bca56kdpvyz2mwhaaxd895hx2yifir-gnome-shell-gsconnect-13-alpha/share/nautilus-python/extensions
Installing /build/source/build/org.gnome.shell.extensions.gsconnect.json to /nix/store/87bca56kdpvyz2mwhaaxd895hx2yifir-gnome-shell-gsconnect-13-alpha/lib/mozilla/native-messaging-hosts
Installing /build/source/data/org.gnome.Shell.Extensions.GSConnect.gschema.xml to /nix/store/87bca56kdpvyz2mwhaaxd895hx2yifir-gnome-shell-gsconnect-13-alpha/share/glib-2.0/schemas
Running custom install script '/build/source/meson/nmh.sh etc'
FAILED: meson-install
/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3.6m /nix/store/0wrv6cips8sfzk04ca67w6vlsgy4lb3z-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/c92k5aqgdcnmy2h1wfsb76fb6xkg7q10-gnome-shell-gsconnect-13-alpha.drv' failed with exit code 1
error: build of '/nix/store/c92k5aqgdcnmy2h1wfsb76fb6xkg7q10-gnome-shell-gsconnect-13-alpha.drv' failed
```
