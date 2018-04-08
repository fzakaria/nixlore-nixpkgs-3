From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-glib: 0.108 -> 0.110
Date: Sun, 08 Apr 2018 01:06:46 +0000
Message-ID: <38582.c379510653@nixpkgs.nixlore.dev>
In-Reply-To: <38582@nixpkgs.nixlore.dev>
References: <38582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38582#issuecomment-379510653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38582&attempt_id=cf12e7d0-44bb-417e-a881-75ee9abb7e60)

Attempted: dbus-glib

Partial log (click to expand)
```
============================================================================
make[3]: *** [Makefile:833: test-suite.log] Error 1
make[3]: Leaving directory '/build/dbus-glib-0.110/dbus-gmain'
make[2]: *** [Makefile:941: check-TESTS] Error 2
make[2]: Leaving directory '/build/dbus-glib-0.110/dbus-gmain'
make[1]: *** [Makefile:1011: check-am] Error 2
make[1]: Leaving directory '/build/dbus-glib-0.110/dbus-gmain'
make: *** [Makefile:524: check-recursive] Error 1
builder for '/nix/store/psjc7p2k3q6dmc3ffphig7cqdckgypv6-dbus-glib-0.110.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/psjc7p2k3q6dmc3ffphig7cqdckgypv6-dbus-glib-0.110.drv' failed
```
