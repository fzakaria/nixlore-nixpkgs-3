From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.3 -> 2.3.4, dovecot_pigeonhole: 0.5.3 -> 0.5.4
Date: Mon, 26 Nov 2018 15:56:43 +0000
Message-ID: <50986.c441690643@nixpkgs.nixlore.dev>
In-Reply-To: <50986@nixpkgs.nixlore.dev>
References: <50986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50986#issuecomment-441690643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50986&attempt_id=d5e0747c-89fb-41ea-ac81-1fbfe8e560fa)

Attempted: nixosTests.dovecot

Partial log (click to expand)
```
building '/nix/store/05cjp5xvl9zzf6is5xafl5ihm4drwfzx-unit-qemu-guest-agent.service.drv'...
cannot build derivation '/nix/store/ni06k6yqbqj0fgx3vh4wxwyx775swip8-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/94zbsg4w38assy5h12gidskhhigad673-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1hxw9az764rndrg5jqi8axlgvyhjyfma-nixos-system-machine-19.03.git.3fd4ef3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qwsphrr171r1m2lhahqrkhki6qhd9121-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/959prnb5agipc6kycl9y01bk6fxs6ah9-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9haqwdyf4xnlhd5l41vzlgc4qnip72gi-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0bs8786nafldn4737ajrcpa9w86mw375-nixos-test-driver-dovecot.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1ngqpylbgyylrlv8wj24r4v7awd7cpml-vm-test-run-dovecot.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1ngqpylbgyylrlv8wj24r4v7awd7cpml-vm-test-run-dovecot.drv' failed
```
