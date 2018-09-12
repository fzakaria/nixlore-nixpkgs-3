From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.10.4 -> 0.11.1
Date: Wed, 12 Sep 2018 20:59:09 +0000
Message-ID: <46580.c420795639@nixpkgs.nixlore.dev>
In-Reply-To: <46580@nixpkgs.nixlore.dev>
References: <46580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46580#issuecomment-420795639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46580&attempt_id=8a9c75e1-2ed8-4eb2-a1ee-0000b27144ea)

Attempted: tests.vault

Partial log (click to expand)
```
checking syntax
building '/nix/store/1j21vg6ss8kv0kh8gnn1iyzmzi5hxr19-initrd.drv'...
36335 blocks
cannot build derivation '/nix/store/2pfbca00acczb2dmqid31lyjbsjvq440-nixos-system-machine-19.03.git.0632fb1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gjsc5c672pdv0yngk112f3594nw8b3b6-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pyxjwfmlr57nvja2d3s0sp0ccplx5z4r-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7ia22c6k85jsgy9x2nan9wcp5scycfc0-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9rdi21j1mkd8xwf5fdbb9al4nk0skz48-nixos-test-driver-vault.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pl3wp7rs8gr4k0ca17sv56icmmgp6i8z-vm-test-run-vault.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pl3wp7rs8gr4k0ca17sv56icmmgp6i8z-vm-test-run-vault.drv' failed
```
