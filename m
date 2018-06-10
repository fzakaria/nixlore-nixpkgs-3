From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.4 -> 0.5.5
Date: Sun, 10 Jun 2018 09:14:34 +0000
Message-ID: <41785.c396033812@nixpkgs.nixlore.dev>
In-Reply-To: <41785@nixpkgs.nixlore.dev>
References: <41785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41785#issuecomment-396033812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41785&attempt_id=77a5ee08-32ea-4487-a97c-8db5be023f79)

Attempted: sequeler

Partial log (click to expand)
```
Installing /build/source/data/assets/icons/128x128/com.github.alecaddd.sequeler.svg to /nix/store/78zpn1z3ppffdpq8hix4lgmhd1716hhj-sequeler-0.5.5/share/icons/hicolor/scalable/apps
Installing /build/source/schemas/com.github.alecaddd.sequeler.gschema.xml to /nix/store/78zpn1z3ppffdpq8hix4lgmhd1716hhj-sequeler-0.5.5/share/glib-2.0/schemas
Running custom install script '/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/bin/python3.6m /nix/store/3pihsh6nsn4nwy71hvz1p05fwj3dbk5c-meson-0.46.1/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=com.github.alecaddd.sequeler'
Running custom install script '/usr/bin/env python3 /build/source/meson/post_install.py'
Failed to run install script '/usr/bin/env python3 /build/source/meson/post_install.py'
FAILED: meson-install
/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/bin/python3.6m /nix/store/3pihsh6nsn4nwy71hvz1p05fwj3dbk5c-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/ms4zrx1w5gzl83n7xhq5bcbwjaqld1fj-sequeler-0.5.5.drv' failed with exit code 1
error: build of '/nix/store/ms4zrx1w5gzl83n7xhq5bcbwjaqld1fj-sequeler-0.5.5.drv' failed
```
