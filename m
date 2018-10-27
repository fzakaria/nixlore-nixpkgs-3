From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsyslogd & syslog-nd: fix broken module
Date: Sat, 27 Oct 2018 16:52:54 +0000
Message-ID: <47306.c433636807@nixpkgs.nixlore.dev>
In-Reply-To: <47306@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306#issuecomment-433636807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47306&attempt_id=8406d939-b31c-4c88-b6b0-6d2ca2f19a1f)

Attempted: tests.systemd, tests.rsyslogd

Partial log (click to expand)
```
cannot build derivation '/nix/store/dzz7mzcpjvgd41am9zzal2daxrk6dgyw-lightdm-gtk-greeter.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xhcyy9zrm8m374fyi5cryw4qg3zdhn02-lightdm.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dvii4hdpxqg7bi14xhnapibhh8xg1yz7-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ypqyxw19h4vlm40vq01y2ljq8m1izw52-nixos-system-machine-19.03.git.1504f8c.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w30f00h8fkqj6fkm89rxi8aabqahapbk-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b75ab819j95hdhfrv3jif9dadf53gprl-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gcybx0v0wkalkpmcvzi4rjrd4ryf9jsh-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/brhylcya7d0s8wb2ylg0jcgqjnz0j0bn-nixos-test-driver-systemd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b03i4krzga03gr2hva56b7r569vzih23-vm-test-run-systemd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b03i4krzga03gr2hva56b7r569vzih23-vm-test-run-systemd.drv' failed
```
