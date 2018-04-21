From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gnome3-gdm: fix broken test
Date: Sat, 21 Apr 2018 11:38:06 +0000
Message-ID: <39297.c383288376@nixpkgs.nixlore.dev>
In-Reply-To: <39297@nixpkgs.nixlore.dev>
References: <39297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39297#issuecomment-383288376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39297&attempt_id=ec6be289-46a9-48ef-b732-0621bd4ea427)

Attempted: tests.gnome3-gdm

Partial log (click to expand)
```
cannot build derivation '/nix/store/lbnvhf7ws70774wgiypzghqzamwwz0qd-user-units.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/3ly6b86ifziwb5anwyrwbnpd7blvfg3y-system-units.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/da78z2y85jkapxl750irkds1y2g68c74-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/jj0ycd3d67kv2fyjjipr2ns5s2wdb7lh-nixos-system-machine-18.09.git.6c9c188.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/zvl39a6hgc1pn5l1wx7h0p3lh6g0smja-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lqr6k423dqsmv2fv8wqil3fx1kni02nk-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nfcs4fa7j3p6ljd83dbijfwplyj4llwr-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jmz28n3w7s8j8hpcd1mbjlxg956ldas9-nixos-test-driver-gnome3-gdm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/da35hffhp2p3x99rfb0y9pz534prlp80-vm-test-run-gnome3-gdm.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/da35hffhp2p3x99rfb0y9pz534prlp80-vm-test-run-gnome3-gdm.drv' failed
```
