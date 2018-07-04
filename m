From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 0.99.1 -> 0.99.2
Date: Wed, 04 Jul 2018 15:50:19 +0000
Message-ID: <43011.c402514651@nixpkgs.nixlore.dev>
In-Reply-To: <43011@nixpkgs.nixlore.dev>
References: <43011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43011#issuecomment-402514651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43011&attempt_id=19675f8d-0e0a-4602-9a05-11d46959cc50)

Attempted: tests.flatpak

Partial log (click to expand)
```
cannot build derivation '/nix/store/mb8mgk8vidzq3i90b8vn8q1vd63d8mn9-unit-display-manager.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/872vzvz9c1ifjwpqzjdg1vaip7yq8fjs-system-units.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/503vkxw8kjqpyz03q6z27h7028ircn0v-etc.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/mbb6vvxcj39wf6c0wmsfpzsk4wkaaczn-nixos-system-machine-18.09.git.52b5d45.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yfng0m4s9n1wkiwrf9n5280adrnp3p7q-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v2i6pxd3dy9nj9hl1x3difl8namixdba-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8gc5vxn87x1gw6m5ia92r48zpr5pdajw-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bxb6bqrgsn9s1mgv37j5cz2cxig693cz-nixos-test-driver-flatpak.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7s9dm7hkfjc6d8fzs73kbbhsa0sqyyhf-vm-test-run-flatpak.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7s9dm7hkfjc6d8fzs73kbbhsa0sqyyhf-vm-test-run-flatpak.drv' failed
```
