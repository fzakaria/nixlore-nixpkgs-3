From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: check alertmanager configuration
Date: Sun, 04 Nov 2018 19:07:56 +0000
Message-ID: <49756.c435696617@nixpkgs.nixlore.dev>
In-Reply-To: <49756@nixpkgs.nixlore.dev>
References: <49756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49756#issuecomment-435696617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49756&attempt_id=0c0b620e-496c-4621-adba-c581e117aa19)

Attempted: tests.prometheus

Partial log (click to expand)
```
building '/nix/store/x1xgkrnrkh4h8cfjyfk3jnx4ga0qvibb-system-units.drv'...
cannot build derivation '/nix/store/drnijcrqbhzzbh48pirwra4b0dngyvb8-etc.drv': 1 dependencies couldn't be built
building '/nix/store/agfz7s7qm01mbh6pfl0g3vbvaqmjh9nr-users-groups.json.drv'...
cannot build derivation '/nix/store/4xrchh7qfrghvx9rgnwlbl7hhmdbzf7x-nixos-system-one-19.03.git.5c7d715.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zh1phba7q76z4472zzdsc48qzvlw7qhl-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/725y6dn0gbb7fizl3q1zr8li00f2pwl6-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gd0rg6brgxwq20z4xhmlrzig5k642yx5-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xm31rj8kmz05hnrb43gclk4irzg97z6n-nixos-test-driver-prometheus.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/paqg2y1spidiz6r8ry8c3w4vnk7mf3mm-vm-test-run-prometheus.drv': 1 dependencies couldn't be built
error: build of '/nix/store/paqg2y1spidiz6r8ry8c3w4vnk7mf3mm-vm-test-run-prometheus.drv' failed
```
