From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.108 -> 1.0.109
Date: Thu, 20 Sep 2018 23:54:18 +0000
Message-ID: <47079.c423370744@nixpkgs.nixlore.dev>
In-Reply-To: <47079@nixpkgs.nixlore.dev>
References: <47079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47079#issuecomment-423370744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47079&attempt_id=8bc47ab7-7a08-41fb-b7ed-be106549f9b5)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/qxrknpgkxk8iwsf363079wvblycr331f-debootstrap-1.0.109/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/qxrknpgkxk8iwsf363079wvblycr331f-debootstrap-1.0.109/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/qxrknpgkxk8iwsf363079wvblycr331f-debootstrap-1.0.109/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/qxrknpgkxk8iwsf363079wvblycr331f-debootstrap-1.0.109/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/qxrknpgkxk8iwsf363079wvblycr331f-debootstrap-1.0.109/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/qxrknpgkxk8iwsf363079wvblycr331f-debootstrap-1.0.109/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/qxrknpgkxk8iwsf363079wvblycr331f-debootstrap-1.0.109/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
/nix/store/qxrknpgkxk8iwsf363079wvblycr331f-debootstrap-1.0.109/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/ya8ac4xr414i4s194n48mmm0y65af4bw-gnumake-4.2.1/bin/make -f"
checking for references to /build in /nix/store/qxrknpgkxk8iwsf363079wvblycr331f-debootstrap-1.0.109...
/nix/store/qxrknpgkxk8iwsf363079wvblycr331f-debootstrap-1.0.109
```
