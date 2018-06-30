From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: 0.9.16 -> 0.9.35
Date: Sat, 30 Jun 2018 12:23:03 +0000
Message-ID: <42813.c401537859@nixpkgs.nixlore.dev>
In-Reply-To: <42813@nixpkgs.nixlore.dev>
References: <42813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42813#issuecomment-401537859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42813&attempt_id=a6056b88-0411-499b-ace3-b2fb9d28fd21)

Attempted: eolie

Partial log (click to expand)
```
Installing /build/eolie/search-provider/eolie-search-provider.ini to /nix/store/0hmazpa9s6vn49m5mg2vksz0ilkhv3z5-eolie-0.9.35/share/gnome-shell/search-providers
Installing /build/eolie/build/eolie to /nix/store/0hmazpa9s6vn49m5mg2vksz0ilkhv3z5-eolie-0.9.35/bin
Running custom install script '/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3.6m /nix/store/qvlzjb8p7g93lpylrpiwg4sfgsmkagm8-meson-0.46.1/bin/meson --internal gettext install --subdir=subprojects/po --localedir=share/locale --pkgname=eolie'
Running custom install script '/usr/bin/env python3 /build/eolie/meson_post_install.py'
Failed to run install script '/usr/bin/env python3 /build/eolie/meson_post_install.py'
FAILED: meson-install
/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3.6m /nix/store/qvlzjb8p7g93lpylrpiwg4sfgsmkagm8-meson-0.46.1/bin/meson --internal install /build/eolie/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/r07ghci993lcndky933x99rx1a4vq3qq-eolie-0.9.35.drv' failed with exit code 1
error: build of '/nix/store/r07ghci993lcndky933x99rx1a4vq3qq-eolie-0.9.35.drv' failed
```
