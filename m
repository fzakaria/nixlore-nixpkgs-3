From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.105 -> 1.0.106
Date: Wed, 11 Jul 2018 13:27:43 +0000
Message-ID: <43353.c404168593@nixpkgs.nixlore.dev>
In-Reply-To: <43353@nixpkgs.nixlore.dev>
References: <43353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43353#issuecomment-404168593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43353&attempt_id=5e6a41ed-5cb3-4430-bb51-efe6a11d0ccb)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/wmj6hfflhjf57gb50fbzs873wf48vv4l-debootstrap-1.0.106/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/wmj6hfflhjf57gb50fbzs873wf48vv4l-debootstrap-1.0.106/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/wmj6hfflhjf57gb50fbzs873wf48vv4l-debootstrap-1.0.106/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/wmj6hfflhjf57gb50fbzs873wf48vv4l-debootstrap-1.0.106/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/wmj6hfflhjf57gb50fbzs873wf48vv4l-debootstrap-1.0.106/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/wmj6hfflhjf57gb50fbzs873wf48vv4l-debootstrap-1.0.106/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3/bin/perl"
/nix/store/wmj6hfflhjf57gb50fbzs873wf48vv4l-debootstrap-1.0.106/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/skhln4h6pr33j3n38c75icd0qki2xlxd-gnumake-4.2.1/bin/make -f"
/nix/store/wmj6hfflhjf57gb50fbzs873wf48vv4l-debootstrap-1.0.106/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wmj6hfflhjf57gb50fbzs873wf48vv4l-debootstrap-1.0.106...
/nix/store/wmj6hfflhjf57gb50fbzs873wf48vv4l-debootstrap-1.0.106
```
