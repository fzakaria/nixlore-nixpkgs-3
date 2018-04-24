From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: improve keymap tests
Date: Tue, 24 Apr 2018 09:58:54 +0000
Message-ID: <39400.c383875164@nixpkgs.nixlore.dev>
In-Reply-To: <39400@nixpkgs.nixlore.dev>
References: <39400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39400#issuecomment-383875164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39400&attempt_id=c947bdde-b469-4cda-8e12-e160b5844d52)

Attempted: tests.keymap.colemak

Partial log (click to expand)
```
cannot build derivation '/nix/store/6fs5pcs38yk83zshbwpd19h067w4llrx-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4r9i25dqkzfyjflqy9xh7p569jnvi61f-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z1hpnas8mh2jhz6z8qy7715hpv971l6i-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7d870isrnxysjiryzdfx3z63xh7b7xp0-nixos-system-machine-18.09.git.dd4d1a4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/srdj9y73bdxf0m12gcirwa0jjsa9vd6f-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kqam08i23b5cjblaynj6apxvg344dhiq-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2nsagj1fqjkn0nb2cp7ywcdav1ymsb0r-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cl4kasd95x05d38rzl2vrqsk7ap2mp52-nixos-test-driver-keymap-colemak.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m26z62v6hi9qvvmq25sqy7q29fg7rsnd-vm-test-run-keymap-colemak.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/m26z62v6hi9qvvmq25sqy7q29fg7rsnd-vm-test-run-keymap-colemak.drv' failed
```
