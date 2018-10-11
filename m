From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redmine: refactor, cleanup, bug fix, and add functionality
Date: Thu, 11 Oct 2018 13:37:24 +0000
Message-ID: <48189.c428958241@nixpkgs.nixlore.dev>
In-Reply-To: <48189@nixpkgs.nixlore.dev>
References: <48189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48189#issuecomment-428958241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48189&attempt_id=8899b659-6e93-4fb4-8683-a5f16eaf19ed)

Attempted: tests.redmine

Partial log (click to expand)
```
cannot build derivation '/nix/store/h72c98qwzifg9qi18fbjx35b2w70zdvk-unit-redmine.service.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0na68pngr6dps7fa6flyxpxm2fp48zlq-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zbfw0is8xmg4yc9hb3w5i8h2idhr0h11-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fhpw2f9cx607r036jnxkvpkf0hgxjqxp-nixos-system-machine-19.03.git.604f565.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xwqc4rdr9wfjclq0p8pr5piwq9wmwmx4-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k42s17vm2kkpsa5djzfvlp1ixlfq5bmn-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qhsika3av2kwm52w29iv6x3a00wjph37-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b24608wmmilbsgvdaglpslyxga02dd5c-nixos-test-driver-redmine.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k2zv7x5kivvzkagjkvvv01aw4zv37llr-vm-test-run-redmine.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k2zv7x5kivvzkagjkvvv01aw4zv37llr-vm-test-run-redmine.drv' failed
```
