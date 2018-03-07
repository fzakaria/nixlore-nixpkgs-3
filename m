From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vault: 0.9.4 -> 0.9.5, fix test
Date: Wed, 07 Mar 2018 23:10:49 +0000
Message-ID: <36458.c371318933@nixpkgs.nixlore.dev>
In-Reply-To: <36458@nixpkgs.nixlore.dev>
References: <36458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36458#issuecomment-371318933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36458&attempt_id=bec60a7d-d216-4e4f-8c0c-3861a6a9f356)

Partial log (click to expand)
```
cannot build derivation '/nix/store/7dg1rlr8bmy2wpgdg967b639hr0ib8xd-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/knv5lcryk5s6c7js0d78lr67i8sfh27s-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s2wx11hzxxa20grd4sn085m297vza3xg-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kpjm163jf92bp60kz0zkg8v3f1wq1i2z-nixos-system-machine-18.09.git.cb59bec.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/znsgm4ll64620h8pw1vq1qxh5q53mrdx-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hi78k7zqllivb07zvki4x7shrhc66q5b-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1klis8ggw9s4zw18w01mb9appps58m21-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pk2ffm09lzpilc9ymv7n4d7fdwkh9w00-nixos-test-driver-vault.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rpzk1x14ccqhkxdsyahlvyrqwy3fngxj-vm-test-run-vault.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rpzk1x14ccqhkxdsyahlvyrqwy3fngxj-vm-test-run-vault.drv' failed
```
