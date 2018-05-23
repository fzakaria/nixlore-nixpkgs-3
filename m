From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.99 -> 1.0.100
Date: Wed, 23 May 2018 08:03:30 +0000
Message-ID: <40974.c391257662@nixpkgs.nixlore.dev>
In-Reply-To: <40974@nixpkgs.nixlore.dev>
References: <40974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40974#issuecomment-391257662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40974&attempt_id=97914bd6-079b-4371-92cd-661d59201dbd)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/kvay5cmf1ppm4c198pqas06cq12sdjlz-debootstrap-1.0.100/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/kvay5cmf1ppm4c198pqas06cq12sdjlz-debootstrap-1.0.100/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/kvay5cmf1ppm4c198pqas06cq12sdjlz-debootstrap-1.0.100/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/kvay5cmf1ppm4c198pqas06cq12sdjlz-debootstrap-1.0.100/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/kvay5cmf1ppm4c198pqas06cq12sdjlz-debootstrap-1.0.100/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/kvay5cmf1ppm4c198pqas06cq12sdjlz-debootstrap-1.0.100/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/lind05r5ydb20phsj39zf7kyjkavwj02-perl-5.24.3/bin/perl"
/nix/store/kvay5cmf1ppm4c198pqas06cq12sdjlz-debootstrap-1.0.100/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/qgki7xkq69fz0yrr3chfvpgp7xz1199v-gnumake-4.2.1/bin/make -f"
/nix/store/kvay5cmf1ppm4c198pqas06cq12sdjlz-debootstrap-1.0.100/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kvay5cmf1ppm4c198pqas06cq12sdjlz-debootstrap-1.0.100...
/nix/store/kvay5cmf1ppm4c198pqas06cq12sdjlz-debootstrap-1.0.100
```
