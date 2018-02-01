From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: fix CVE-2017-15132
Date: Thu, 01 Feb 2018 03:06:33 +0000
Message-ID: <34483.c362144420@nixpkgs.nixlore.dev>
In-Reply-To: <34483@nixpkgs.nixlore.dev>
References: <34483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34483#issuecomment-362144420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34483&attempt_id=none)

Partial log (click to expand)
```
building '/nix/store/vfnw01y3g677kfvs9m53vvhrr1839zl2-unit-postfix.service.drv'...
cannot build derivation '/nix/store/4idg3l29lyp3y9zibixjqiw45gzch5iy-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/249im139hjry15cq5vs0841vdsrh1lq5-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/z3kss4wns99v5v9qsx5cvzzmzgr9yxd9-nixos-system-machine-18.03.git.90496ed.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yy2rszx5i7lyc8gkpgnhvm0s5vgn72jj-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1ygrnfa1c42b66sxk40a7rjccizlg2nw-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3k32wqnggikil6s2lfpsish6ralzrgg2-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9fd4q5kzrzfvsxmnjllr988w6vsq8d9x-nixos-test-driver-dovecot.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8hsqqlnq7yc0h38lldgnqgrg57gq86g6-vm-test-run-dovecot.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8hsqqlnq7yc0h38lldgnqgrg57gq86g6-vm-test-run-dovecot.drv' failed
```
