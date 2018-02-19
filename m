From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Mon, 19 Feb 2018 14:05:22 +0000
Message-ID: <27688.c366702454@nixpkgs.nixlore.dev>
In-Reply-To: <27688@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#issuecomment-366702454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27688&attempt_id=3aeed6d8-349b-4a9b-80d9-1cb56234f1bc)

Partial log (click to expand)
```
cannot build derivation '/nix/store/gmd87q3diy277lajrczx8yly9nwlcc8d-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hz6sc6xwvvda58wiwxa1lh6bkg75640g-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vs14ca32s2abfkbs81p83naz24j9846p-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xxlwrqfsqfhbphbdvl0j6hs35kzs95w8-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yb3bf7fqky0sg90xgadx8nbp0512qmya-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z6gyca4ngsxb2g8md6sncwb1igk8dhfb-nixos-test-driver-networking-proxy.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/k9fbkggl1w55f3ilr01iy1v0nzs44b3k-nixos-test-driver-nfs.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/l6yhr2nqzr8qpmw6r2gj9121mrsm1x4r-vm-test-run-networking-proxy.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k05m4hws5qznf56b7di137zbw2llbwa2-vm-test-run-nfs.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/k05m4hws5qznf56b7di137zbw2llbwa2-vm-test-run-nfs.drv', '/nix/store/l6yhr2nqzr8qpmw6r2gj9121mrsm1x4r-vm-test-run-networking-proxy.drv' failed
```
