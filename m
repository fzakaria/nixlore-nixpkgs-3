From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.97 -> 1.0.98
Date: Thu, 17 May 2018 15:43:40 +0000
Message-ID: <40682.c389912882@nixpkgs.nixlore.dev>
In-Reply-To: <40682@nixpkgs.nixlore.dev>
References: <40682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40682#issuecomment-389912882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40682&attempt_id=a97f046b-f33f-44f0-998c-c16ccfba666d)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/f7lbh54ff161hv8lcq0zv550fms2m0n5-debootstrap-1.0.98/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/f7lbh54ff161hv8lcq0zv550fms2m0n5-debootstrap-1.0.98/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/f7lbh54ff161hv8lcq0zv550fms2m0n5-debootstrap-1.0.98/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/f7lbh54ff161hv8lcq0zv550fms2m0n5-debootstrap-1.0.98/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/f7lbh54ff161hv8lcq0zv550fms2m0n5-debootstrap-1.0.98/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/f7lbh54ff161hv8lcq0zv550fms2m0n5-debootstrap-1.0.98/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/f7lbh54ff161hv8lcq0zv550fms2m0n5-debootstrap-1.0.98/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/lind05r5ydb20phsj39zf7kyjkavwj02-perl-5.24.3/bin/perl"
/nix/store/f7lbh54ff161hv8lcq0zv550fms2m0n5-debootstrap-1.0.98/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/qgki7xkq69fz0yrr3chfvpgp7xz1199v-gnumake-4.2.1/bin/make -f"
checking for references to /build in /nix/store/f7lbh54ff161hv8lcq0zv550fms2m0n5-debootstrap-1.0.98...
/nix/store/f7lbh54ff161hv8lcq0zv550fms2m0n5-debootstrap-1.0.98
```
