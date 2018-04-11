From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-glib: 0.108 -> 0.110
Date: Wed, 11 Apr 2018 08:10:26 +0000
Message-ID: <38736.c380366218@nixpkgs.nixlore.dev>
In-Reply-To: <38736@nixpkgs.nixlore.dev>
References: <38736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38736#issuecomment-380366218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38736&attempt_id=74cb0ae6-e749-4946-ab71-b6b67e42abeb)

Attempted: dbus-glib

Partial log (click to expand)
```
============================================================================
make[3]: *** [Makefile:833: test-suite.log] Error 1
make[3]: Leaving directory '/tmp/nix-build-dbus-glib-0.110.drv-0/dbus-glib-0.110/dbus-gmain'
make[2]: *** [Makefile:941: check-TESTS] Error 2
make[2]: Leaving directory '/tmp/nix-build-dbus-glib-0.110.drv-0/dbus-glib-0.110/dbus-gmain'
make[1]: *** [Makefile:1011: check-am] Error 2
make[1]: Leaving directory '/tmp/nix-build-dbus-glib-0.110.drv-0/dbus-glib-0.110/dbus-gmain'
make: *** [Makefile:524: check-recursive] Error 1
builder for ‘/nix/store/h56jrpnhld3ha6hcd4av2ah97nd03iyb-dbus-glib-0.110.drv’ failed with exit code 2
error: build of ‘/nix/store/h56jrpnhld3ha6hcd4av2ah97nd03iyb-dbus-glib-0.110.drv’ failed
```
