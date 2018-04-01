From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.93 -> 1.0.95
Date: Sun, 01 Apr 2018 11:11:18 +0000
Message-ID: <38296.c377779497@nixpkgs.nixlore.dev>
In-Reply-To: <38296@nixpkgs.nixlore.dev>
References: <38296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38296#issuecomment-377779497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38296&attempt_id=5bc84ebe-5e82-43a5-889b-bf17fe8a552c)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/n31jy60zsldq7h8l9c9pwn77avsf6hb1-debootstrap-1.0.95/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/n31jy60zsldq7h8l9c9pwn77avsf6hb1-debootstrap-1.0.95/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/n31jy60zsldq7h8l9c9pwn77avsf6hb1-debootstrap-1.0.95/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/n31jy60zsldq7h8l9c9pwn77avsf6hb1-debootstrap-1.0.95/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/n31jy60zsldq7h8l9c9pwn77avsf6hb1-debootstrap-1.0.95/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/n31jy60zsldq7h8l9c9pwn77avsf6hb1-debootstrap-1.0.95/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/n31jy60zsldq7h8l9c9pwn77avsf6hb1-debootstrap-1.0.95/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/2b00viz833xdfkaszbhgr63jma2zbsaa-gnumake-4.2.1/bin/make -f"
/nix/store/n31jy60zsldq7h8l9c9pwn77avsf6hb1-debootstrap-1.0.95/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/n31jy60zsldq7h8l9c9pwn77avsf6hb1-debootstrap-1.0.95...
/nix/store/n31jy60zsldq7h8l9c9pwn77avsf6hb1-debootstrap-1.0.95
```
