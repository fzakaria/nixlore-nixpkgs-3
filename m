From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.6 -> 1.1.7
Date: Sun, 12 Aug 2018 19:03:54 +0000
Message-ID: <44933.c412364587@nixpkgs.nixlore.dev>
In-Reply-To: <44933@nixpkgs.nixlore.dev>
References: <44933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44933#issuecomment-412364587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44933&attempt_id=857b5f73-9665-4136-b0bc-b9f646065cfa)

Attempted: tests.borgbackup

Partial log (click to expand)
```
cannot build derivation '/nix/store/4gmzwyrfax3mnn6sdiyz3hhg0fyq3ar4-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l2lv3fvz5y5q9qnlhlvg1p4q929fvhj4-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qsb6wy6h4c6a9ar344mrz7f8qmg28pwx-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s58kgl1lzm5n2hagr8rnwikg00qm96xi-nixos-system-server-18.09.git.9150689.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bk0gcwfqiw3a2fyx2msw8nljaqp6pav5-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d1zinsr6ghpj2fiy47xrgnh255p66s4y-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ck9xs5idg0gin3i26rcsxx8703x06icl-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4rpsa5aj36rynpp4hbihpqfcwn26hi0z-nixos-test-driver-borgbackup.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wsmv1qmb008zmhwhfi1c1gkl5jw6hbx3-vm-test-run-borgbackup.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wsmv1qmb008zmhwhfi1c1gkl5jw6hbx3-vm-test-run-borgbackup.drv' failed
```
