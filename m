From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-keyring: add option to enable the daemon as systemd service
Date: Sun, 04 Mar 2018 19:52:19 +0000
Message-ID: <36296.c370258188@nixpkgs.nixlore.dev>
In-Reply-To: <36296@nixpkgs.nixlore.dev>
References: <36296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36296#issuecomment-370258188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36296&attempt_id=092ea97f-2bb4-48cb-b8af-a860ea4dd146)

Partial log (click to expand)
```
checking for references to /build in /nix/store/z2cvwbl3q42lvdc90d3x7mzphn6hw9b4-perl-List-Compare-0.53-devdoc...
building '/nix/store/1yrhpl6yfrx2lpddxhyq43cb2vsanqhp-install-grub.sh.drv'...
37922 blocks
cannot build derivation '/nix/store/86f4157zb94lwx5j2sjw7dnjrfn7awd0-nixos-system-machine-18.03.git.c940c85.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bp8m1dwrxa9l1zwm2i5dk4j0hn4qn4m2-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r1r6krq54qrk4ivvjld2qm7rwmr2kz01-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0pvlys5yc3ck5ll3a0lmd876fcbj21g8-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jyrg2v8jya1g4xan9fga5bpam1kd8i6h-nixos-test-driver-gnome-keyring.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qsn8vpd3b04g8gziqyrvcfk51895dsf2-vm-test-run-gnome-keyring.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qsn8vpd3b04g8gziqyrvcfk51895dsf2-vm-test-run-gnome-keyring.drv' failed
```
