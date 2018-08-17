From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debootstrap: 1.0.106 -> 1.0.107
Date: Fri, 17 Aug 2018 12:10:39 +0000
Message-ID: <45249.c413845824@nixpkgs.nixlore.dev>
In-Reply-To: <45249@nixpkgs.nixlore.dev>
References: <45249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45249#issuecomment-413845824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45249&attempt_id=3acc5978-7356-4ccf-8c93-2185e347001e)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/v3rjjnv6bv8b89zxwscby1kxpcj8n243-debootstrap-1.0.107/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/v3rjjnv6bv8b89zxwscby1kxpcj8n243-debootstrap-1.0.107/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/v3rjjnv6bv8b89zxwscby1kxpcj8n243-debootstrap-1.0.107/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/v3rjjnv6bv8b89zxwscby1kxpcj8n243-debootstrap-1.0.107/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/v3rjjnv6bv8b89zxwscby1kxpcj8n243-debootstrap-1.0.107/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/v3rjjnv6bv8b89zxwscby1kxpcj8n243-debootstrap-1.0.107/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/v3rjjnv6bv8b89zxwscby1kxpcj8n243-debootstrap-1.0.107/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl"
/nix/store/v3rjjnv6bv8b89zxwscby1kxpcj8n243-debootstrap-1.0.107/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/2j519jciaav3d1x6rb5dzx4hnm2mfpla-gnumake-4.2.1/bin/make -f"
checking for references to /build in /nix/store/v3rjjnv6bv8b89zxwscby1kxpcj8n243-debootstrap-1.0.107...
/nix/store/v3rjjnv6bv8b89zxwscby1kxpcj8n243-debootstrap-1.0.107
```
