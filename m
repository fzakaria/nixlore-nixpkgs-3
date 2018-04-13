From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Fri, 13 Apr 2018 11:02:10 +0000
Message-ID: <33679.c381101830@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#issuecomment-381101830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33679&attempt_id=9d078031-2787-4a6f-8d41-b966d58f154c)

Attempted: tests.deluge

Partial log (click to expand)
```
cannot build derivation '/nix/store/5kj5km8z8iig5v5h4cl3qsvb9c5ngfv0-nixos-system-server-18.09.git.e969307.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4801gypvwj385zr3327jdw9sylvfk4pl-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9q8d9i7vqsyk9l2pma2akybbaikkyi00-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6hign6adsf1yikm75cqyhs8z4wp1ly4y-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/afa9ppx4300wfs7xqscmvzsz5sn1q3m1-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j9fs4la6ffmlrx48j6907cy565f16f6v-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pdx0sdpk5zzk2m5ziic5i0fm52g0xwy1-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ks5v0hwa77h1davxxpzhcv75vr556pk7-nixos-test-driver-deluge.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3g5w6n4ls2ac0s6mx16m3z7lp4bplrvj-vm-test-run-deluge.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3g5w6n4ls2ac0s6mx16m3z7lp4bplrvj-vm-test-run-deluge.drv' failed
```
