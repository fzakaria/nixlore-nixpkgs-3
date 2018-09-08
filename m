From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kconfig-frontends: update and fixups
Date: Sat, 08 Sep 2018 00:53:36 +0000
Message-ID: <46351.c419600358@nixpkgs.nixlore.dev>
In-Reply-To: <46351@nixpkgs.nixlore.dev>
References: <46351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46351#issuecomment-419600358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46351&attempt_id=999f2af1-22a9-42e4-8969-dc7618f1579d)

Attempted: kconfig-frontends

Partial log (click to expand)
```
shrinking /nix/store/fx7phsgfwpq3zipcxsvl7lvz6hxc0qpx-kconfig-frontends-4.11.0.1/lib/libkconfig-parser-4.11.0.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx7phsgfwpq3zipcxsvl7lvz6hxc0qpx-kconfig-frontends-4.11.0.1/lib  /nix/store/fx7phsgfwpq3zipcxsvl7lvz6hxc0qpx-kconfig-frontends-4.11.0.1/bin
patching script interpreter paths in /nix/store/fx7phsgfwpq3zipcxsvl7lvz6hxc0qpx-kconfig-frontends-4.11.0.1
/nix/store/fx7phsgfwpq3zipcxsvl7lvz6hxc0qpx-kconfig-frontends-4.11.0.1/bin/.kconfig-diff-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
/nix/store/fx7phsgfwpq3zipcxsvl7lvz6hxc0qpx-kconfig-frontends-4.11.0.1/bin/kconfig-merge: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/fx7phsgfwpq3zipcxsvl7lvz6hxc0qpx-kconfig-frontends-4.11.0.1/bin/kconfig-tweak: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/fx7phsgfwpq3zipcxsvl7lvz6hxc0qpx-kconfig-frontends-4.11.0.1/bin/kconfig: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fx7phsgfwpq3zipcxsvl7lvz6hxc0qpx-kconfig-frontends-4.11.0.1...
/nix/store/fx7phsgfwpq3zipcxsvl7lvz6hxc0qpx-kconfig-frontends-4.11.0.1
```
