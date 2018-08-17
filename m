From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debootstrap: 1.0.106 -> 1.0.107
Date: Fri, 17 Aug 2018 12:10:55 +0000
Message-ID: <45249.c413845888@nixpkgs.nixlore.dev>
In-Reply-To: <45249@nixpkgs.nixlore.dev>
References: <45249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45249#issuecomment-413845888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45249&attempt_id=c1be641b-57ba-4ad9-b5c7-140199195c2b)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/rlqhngqp2fjzhf2dxqdsgf3hqr9di4nb-debootstrap-1.0.107/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/rlqhngqp2fjzhf2dxqdsgf3hqr9di4nb-debootstrap-1.0.107/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/rlqhngqp2fjzhf2dxqdsgf3hqr9di4nb-debootstrap-1.0.107/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/rlqhngqp2fjzhf2dxqdsgf3hqr9di4nb-debootstrap-1.0.107/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/rlqhngqp2fjzhf2dxqdsgf3hqr9di4nb-debootstrap-1.0.107/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/rlqhngqp2fjzhf2dxqdsgf3hqr9di4nb-debootstrap-1.0.107/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/zkw0jd6fnsm56zsb4w68d11vvgg9s4ns-perl-5.24.4/bin/perl"
/nix/store/rlqhngqp2fjzhf2dxqdsgf3hqr9di4nb-debootstrap-1.0.107/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/flaj849c829264n4gdp4apx39j07p4k9-gnumake-4.2.1/bin/make -f"
/nix/store/rlqhngqp2fjzhf2dxqdsgf3hqr9di4nb-debootstrap-1.0.107/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rlqhngqp2fjzhf2dxqdsgf3hqr9di4nb-debootstrap-1.0.107...
/nix/store/rlqhngqp2fjzhf2dxqdsgf3hqr9di4nb-debootstrap-1.0.107
```
