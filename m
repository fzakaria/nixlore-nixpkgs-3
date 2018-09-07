From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.107 -> 1.0.108
Date: Fri, 07 Sep 2018 07:05:17 +0000
Message-ID: <46294.c419344005@nixpkgs.nixlore.dev>
In-Reply-To: <46294@nixpkgs.nixlore.dev>
References: <46294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46294#issuecomment-419344005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46294&attempt_id=6abe2766-c1ff-48bb-a45b-3ea91d22d6a5)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/13av5a4lkdamgg9128xnp7426gqmb103-debootstrap-1.0.108/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/13av5a4lkdamgg9128xnp7426gqmb103-debootstrap-1.0.108/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/13av5a4lkdamgg9128xnp7426gqmb103-debootstrap-1.0.108/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/13av5a4lkdamgg9128xnp7426gqmb103-debootstrap-1.0.108/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/13av5a4lkdamgg9128xnp7426gqmb103-debootstrap-1.0.108/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/13av5a4lkdamgg9128xnp7426gqmb103-debootstrap-1.0.108/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/13av5a4lkdamgg9128xnp7426gqmb103-debootstrap-1.0.108/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
/nix/store/13av5a4lkdamgg9128xnp7426gqmb103-debootstrap-1.0.108/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/ya8ac4xr414i4s194n48mmm0y65af4bw-gnumake-4.2.1/bin/make -f"
checking for references to /build in /nix/store/13av5a4lkdamgg9128xnp7426gqmb103-debootstrap-1.0.108...
/nix/store/13av5a4lkdamgg9128xnp7426gqmb103-debootstrap-1.0.108
```
