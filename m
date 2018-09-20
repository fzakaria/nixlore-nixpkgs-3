From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Thu, 20 Sep 2018 21:32:19 +0000
Message-ID: <47059.c423340661@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423340661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47059&attempt_id=fd102f01-b173-4a17-90d8-07190bdabda8)

Attempted: gnomeExtensions.gsconnect

Partial log (click to expand)
```
Installing /build/source/build/org.gnome.Shell.Extensions.GSConnect.service to /nix/store/hss6p24dmzs4m1njf0p5y06mf74zwi6j-gnome-shell-gsconnect-13-alpha/share/dbus-1/services
Installing /build/source/src/nautilus-gsconnect.py to /nix/store/hss6p24dmzs4m1njf0p5y06mf74zwi6j-gnome-shell-gsconnect-13-alpha/share/nautilus-python/extensions
Installing /build/source/build/org.gnome.shell.extensions.gsconnect.json to /nix/store/hss6p24dmzs4m1njf0p5y06mf74zwi6j-gnome-shell-gsconnect-13-alpha/lib/mozilla/native-messaging-hosts
Installing /build/source/data/org.gnome.Shell.Extensions.GSConnect.gschema.xml to /nix/store/hss6p24dmzs4m1njf0p5y06mf74zwi6j-gnome-shell-gsconnect-13-alpha/share/glib-2.0/schemas
Running custom install script '/build/source/meson/nmh.sh etc'
FAILED: meson-install
/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3.6m /nix/store/rr64y8pqq6xgxhv2g8xwzxfpd9zy06i6-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/5s0a0wd3sar9i90iadxc314il7yc3m25-gnome-shell-gsconnect-13-alpha.drv' failed with exit code 1
error: build of '/nix/store/5s0a0wd3sar9i90iadxc314il7yc3m25-gnome-shell-gsconnect-13-alpha.drv' failed
```
