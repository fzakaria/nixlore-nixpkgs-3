From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Temporary fix for issue #42755
Date: Tue, 10 Jul 2018 08:14:43 +0000
Message-ID: <43115.c403738864@nixpkgs.nixlore.dev>
In-Reply-To: <43115@nixpkgs.nixlore.dev>
References: <43115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43115#issuecomment-403738864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43115&attempt_id=eb5ffff2-e7b8-4bc1-90c0-a47efece6e07)

Attempted: tests.kernel-latest, tests.kernel-lts

Partial log (click to expand)
```
cannot build derivation '/nix/store/2kbdn4175jnr484i8qj83njl3bdw6nyn-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w9ynvxr55wza16z0936jmyysvxqkbfjn-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l8r0rdwp3cqjir6nlqjvpgwq7dnqw1mj-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ny43cl9y6wpagrwnwf4b6qgm3d4nbr1a-nixos-system-machine-18.09.git.e879374.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mamscdixjdwyc48862rlrwhpnhnasp8k-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5k75n90c5a4ygff2bib7v8lnrydvjswj-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fx3qva5xhx2ag9s688fn7b8dqg8ak82w-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w6y2wqmkdmfmy1842g8kl93dzrng1wbh-nixos-test-driver-kernel-latest.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mblyvqqklvv23jarnv7yshc91jgvm6hl-vm-test-run-kernel-latest.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4kp0wbh7wgk7j6264qwhin3c0cw5fs7l-vm-test-run-kernel-lts.drv', '/nix/store/mblyvqqklvv23jarnv7yshc91jgvm6hl-vm-test-run-kernel-latest.drv' failed
```
