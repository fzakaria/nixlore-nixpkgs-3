From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-glib: 0.108 -> 0.110
Date: Wed, 11 Apr 2018 08:11:31 +0000
Message-ID: <38736.c380366478@nixpkgs.nixlore.dev>
In-Reply-To: <38736@nixpkgs.nixlore.dev>
References: <38736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38736#issuecomment-380366478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38736&attempt_id=92713d19-96ee-4faa-b5dd-8feb01febfb4)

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
