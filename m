From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.99 -> 1.0.100
Date: Wed, 23 May 2018 08:03:32 +0000
Message-ID: <40974.c391257675@nixpkgs.nixlore.dev>
In-Reply-To: <40974@nixpkgs.nixlore.dev>
References: <40974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40974#issuecomment-391257675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40974&attempt_id=f667bdba-3247-4666-a3fe-5108c8b24604)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/g8j2xv68jlpcggliz2as8814pnlls6x5-debootstrap-1.0.100/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/h9w5yn61phv86iirl273bpw5ksq98fzz-gnumake-4.2.1/bin/make -f"
/nix/store/g8j2xv68jlpcggliz2as8814pnlls6x5-debootstrap-1.0.100/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/g8j2xv68jlpcggliz2as8814pnlls6x5-debootstrap-1.0.100/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g8j2xv68jlpcggliz2as8814pnlls6x5-debootstrap-1.0.100/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g8j2xv68jlpcggliz2as8814pnlls6x5-debootstrap-1.0.100/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g8j2xv68jlpcggliz2as8814pnlls6x5-debootstrap-1.0.100/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g8j2xv68jlpcggliz2as8814pnlls6x5-debootstrap-1.0.100/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g8j2xv68jlpcggliz2as8814pnlls6x5-debootstrap-1.0.100/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/g8j2xv68jlpcggliz2as8814pnlls6x5-debootstrap-1.0.100...
/nix/store/g8j2xv68jlpcggliz2as8814pnlls6x5-debootstrap-1.0.100
```
