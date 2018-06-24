From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.102 -> 1.0.103
Date: Sun, 24 Jun 2018 09:33:39 +0000
Message-ID: <42514.c399742879@nixpkgs.nixlore.dev>
In-Reply-To: <42514@nixpkgs.nixlore.dev>
References: <42514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42514#issuecomment-399742879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42514&attempt_id=a150396a-aea8-420a-88c6-139d6b94a910)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/c5pl7aa2jwsf0q4l8lzdn3b99xznyhhv-debootstrap-1.0.103/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/c5pl7aa2jwsf0q4l8lzdn3b99xznyhhv-debootstrap-1.0.103/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/c5pl7aa2jwsf0q4l8lzdn3b99xznyhhv-debootstrap-1.0.103/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/c5pl7aa2jwsf0q4l8lzdn3b99xznyhhv-debootstrap-1.0.103/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/c5pl7aa2jwsf0q4l8lzdn3b99xznyhhv-debootstrap-1.0.103/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/c5pl7aa2jwsf0q4l8lzdn3b99xznyhhv-debootstrap-1.0.103/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/c5pl7aa2jwsf0q4l8lzdn3b99xznyhhv-debootstrap-1.0.103/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3/bin/perl"
/nix/store/c5pl7aa2jwsf0q4l8lzdn3b99xznyhhv-debootstrap-1.0.103/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/skhln4h6pr33j3n38c75icd0qki2xlxd-gnumake-4.2.1/bin/make -f"
checking for references to /build in /nix/store/c5pl7aa2jwsf0q4l8lzdn3b99xznyhhv-debootstrap-1.0.103...
/nix/store/c5pl7aa2jwsf0q4l8lzdn3b99xznyhhv-debootstrap-1.0.103
```
