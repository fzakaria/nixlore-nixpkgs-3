From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: make package configurable
Date: Fri, 10 Aug 2018 00:01:10 +0000
Message-ID: <44848.c411934705@nixpkgs.nixlore.dev>
In-Reply-To: <44848@nixpkgs.nixlore.dev>
References: <44848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44848#issuecomment-411934705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44848&attempt_id=7e98abde-e2c7-49ef-abd3-22e422fbe3bd)

Attempted: tests.vault

Partial log (click to expand)
```
cannot build derivation '/nix/store/flai5fzm9xxgdngb2g0vv6cb5jxnrh9s-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/q6glqxqrkmyk6jmy5mp00c0jj5p3xz9q-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jin80y97524arw8k2vk12inwfscywl6y-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k100h7wvd0ydr447slkpq08pcx8ja8ch-nixos-system-machine-18.09.git.572f948.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/7g8qy1wkyrf5c6b98i4nv5lqhb2h7z61-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bd7sx190q1nlhwamywd0139v1wfli7vm-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rrqyz4jndyvyygs9hx27vxp8fn90pb0i-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1123w4xmpff2zw8rgx4s3za1xmfjvlns-nixos-test-driver-vault.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1qiqiyx6372hcmvqn0b81n9g5dh3wxg6-vm-test-run-vault.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1qiqiyx6372hcmvqn0b81n9g5dh3wxg6-vm-test-run-vault.drv' failed
```
