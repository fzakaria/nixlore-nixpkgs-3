From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.98 -> 1.0.99
Date: Mon, 21 May 2018 03:33:44 +0000
Message-ID: <40863.c390544249@nixpkgs.nixlore.dev>
In-Reply-To: <40863@nixpkgs.nixlore.dev>
References: <40863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40863#issuecomment-390544249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40863&attempt_id=cefd67b3-25bb-4239-86f2-174a2c4c2bcd)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/nnih8xgijkbs82f7xig7q615m9nm8vbd-debootstrap-1.0.99/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/h9w5yn61phv86iirl273bpw5ksq98fzz-gnumake-4.2.1/bin/make -f"
/nix/store/nnih8xgijkbs82f7xig7q615m9nm8vbd-debootstrap-1.0.99/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/nnih8xgijkbs82f7xig7q615m9nm8vbd-debootstrap-1.0.99/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/nnih8xgijkbs82f7xig7q615m9nm8vbd-debootstrap-1.0.99/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/nnih8xgijkbs82f7xig7q615m9nm8vbd-debootstrap-1.0.99/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/nnih8xgijkbs82f7xig7q615m9nm8vbd-debootstrap-1.0.99/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/nnih8xgijkbs82f7xig7q615m9nm8vbd-debootstrap-1.0.99/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/nnih8xgijkbs82f7xig7q615m9nm8vbd-debootstrap-1.0.99/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/nnih8xgijkbs82f7xig7q615m9nm8vbd-debootstrap-1.0.99...
/nix/store/nnih8xgijkbs82f7xig7q615m9nm8vbd-debootstrap-1.0.99
```
