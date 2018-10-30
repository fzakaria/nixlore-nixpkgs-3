From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Collecting systemd units execution times in NixOS tests
Date: Tue, 30 Oct 2018 11:34:02 +0000
Message-ID: <47883.c434266517@nixpkgs.nixlore.dev>
In-Reply-To: <47883@nixpkgs.nixlore.dev>
References: <47883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47883#issuecomment-434266517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47883&attempt_id=42da2d50-7cfd-4cf2-ab31-17b8403f2b3b)

Attempted: tests.boot, tests.postgresql.postgresql100

Partial log (click to expand)
```
cannot build derivation '/nix/store/vcj8yisfvy0l1ls9yz2rnmjq8qgvvfb0-user-units.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x9fzbkd9132bb8fqnxvqr7p5v8jwlxba-etc.drv': 6 dependencies couldn't be built
building '/nix/store/1gjqyb8xsws2hq2x4qmqkilnq1fxp64w-install-grub.sh.drv'...
cannot build derivation '/nix/store/53lfihqvdssrggmyi56sabi2bb7xar0a-nixos-system-machine-19.03.git.caaa35c.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1d8dcmqdkq43m17cl0n7jras7qql346h-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/474rqgm9pca68kw67hy6micfxa0nmpdv-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ihwsdbxk0dl5mqv98xnccnnyf65h7ahd-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3kxhfwixhmhd642qvqi736w6d213rhy4-nixos-test-driver-postgresql100.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k6p9d8nklx5zd1bh8b8qw8cf0p6rkhfq-vm-test-run-postgresql100.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k6p9d8nklx5zd1bh8b8qw8cf0p6rkhfq-vm-test-run-postgresql100.drv' failed
```
