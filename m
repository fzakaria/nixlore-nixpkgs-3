From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various security issues
Date: Sun, 28 Oct 2018 14:46:03 +0000
Message-ID: <49150.c433711960@nixpkgs.nixlore.dev>
In-Reply-To: <49150@nixpkgs.nixlore.dev>
References: <49150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49150#issuecomment-433711960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49150&attempt_id=a0a55fba-4f5a-43ab-bb27-2067a24da761)

Attempted: tests.plasma5

Partial log (click to expand)
```
building '/nix/store/sb02f4x1cnzxpv5yi82zws0h4y3xhg6g-xsession-wrapper.drv'...
building '/nix/store/3hb4bjvqx1sfrfbvzqxbvwdlya7v329h-sddm.conf.drv'...
cannot build derivation '/nix/store/37j5hbm63idrkq04y8siy7l9mg5i217w-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/h3vk19z8pikk2ixjn6xr1g73zwwc39kj-nixos-system-machine-19.03.git.07db5f1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/50djkzr9kx05hbjygdnnbwgibz4l5nh1-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d7ayn91z6p433razm2bnhyn0rs6v6wsn-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x4hk7zh7vr4j0arwxcm8sv0am6dsbg6s-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qraf9dglhxm1qkvjprid7lpkd73lnchq-nixos-test-driver-plasma5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mw088c40hqy7bmh8r20cz82l2kncb0d2-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mw088c40hqy7bmh8r20cz82l2kncb0d2-vm-test-run-plasma5.drv' failed
```
