From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.103 -> 1.0.105
Date: Wed, 04 Jul 2018 21:24:57 +0000
Message-ID: <43030.c402561353@nixpkgs.nixlore.dev>
In-Reply-To: <43030@nixpkgs.nixlore.dev>
References: <43030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43030#issuecomment-402561353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43030&attempt_id=a9bfb05c-53b4-4c1a-80f0-0b197eb90969)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/rnpqawqpqrjkma75mgymakg71vkflb70-debootstrap-1.0.105/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/rnpqawqpqrjkma75mgymakg71vkflb70-debootstrap-1.0.105/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/rnpqawqpqrjkma75mgymakg71vkflb70-debootstrap-1.0.105/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/rnpqawqpqrjkma75mgymakg71vkflb70-debootstrap-1.0.105/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/rnpqawqpqrjkma75mgymakg71vkflb70-debootstrap-1.0.105/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/rnpqawqpqrjkma75mgymakg71vkflb70-debootstrap-1.0.105/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3/bin/perl"
/nix/store/rnpqawqpqrjkma75mgymakg71vkflb70-debootstrap-1.0.105/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/skhln4h6pr33j3n38c75icd0qki2xlxd-gnumake-4.2.1/bin/make -f"
/nix/store/rnpqawqpqrjkma75mgymakg71vkflb70-debootstrap-1.0.105/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rnpqawqpqrjkma75mgymakg71vkflb70-debootstrap-1.0.105...
/nix/store/rnpqawqpqrjkma75mgymakg71vkflb70-debootstrap-1.0.105
```
