From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.95 -> 1.0.97
Date: Fri, 20 Apr 2018 14:57:27 +0000
Message-ID: <39258.c383123517@nixpkgs.nixlore.dev>
In-Reply-To: <39258@nixpkgs.nixlore.dev>
References: <39258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39258#issuecomment-383123517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39258&attempt_id=c51d48e0-2cba-4638-baa5-c3746dd2fe92)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/bc0lwpzgddlr7djzvj9bnnxxr2y4910p-debootstrap-1.0.97/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/bc0lwpzgddlr7djzvj9bnnxxr2y4910p-debootstrap-1.0.97/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/bc0lwpzgddlr7djzvj9bnnxxr2y4910p-debootstrap-1.0.97/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/bc0lwpzgddlr7djzvj9bnnxxr2y4910p-debootstrap-1.0.97/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/bc0lwpzgddlr7djzvj9bnnxxr2y4910p-debootstrap-1.0.97/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/bc0lwpzgddlr7djzvj9bnnxxr2y4910p-debootstrap-1.0.97/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/bc0lwpzgddlr7djzvj9bnnxxr2y4910p-debootstrap-1.0.97/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl"
/nix/store/bc0lwpzgddlr7djzvj9bnnxxr2y4910p-debootstrap-1.0.97/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/21774rzn1p41hid0j1adnbcilpnyrp2r-gnumake-4.2.1/bin/make -f"
checking for references to /build in /nix/store/bc0lwpzgddlr7djzvj9bnnxxr2y4910p-debootstrap-1.0.97...
/nix/store/bc0lwpzgddlr7djzvj9bnnxxr2y4910p-debootstrap-1.0.97
```
