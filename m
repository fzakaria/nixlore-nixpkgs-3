From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-edge: 17.12.0 -> 18.01.0
Date: Thu, 11 Jan 2018 15:01:55 +0000
Message-ID: <33746.r88195821@nixpkgs.nixlore.dev>
In-Reply-To: <33746@nixpkgs.nixlore.dev>
References: <33746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33746#pullrequestreview-88195821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
building path(s) ‘/nix/store/bc62r1lsp0nnrsq59qhsmbn91gp7b093-system-units’
building path(s) ‘/nix/store/3wjsyxizr241w3crh3163vxyh1vpf2pq-xscreensaver.pam’
cannot build derivation ‘/nix/store/xpcr30fh4661c9rsak169fj0q30dhfnf-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xrcw0snza4vclp6sw2n5azdvfbdkcyr6-nixos-system-docker-18.03.git.68980fa.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/j9n7gif6fkcbd09pj37dwvmiiy8sc0k8-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c7knr7m12ygzn2zvsswrwqm08ah4kada-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/inp4lfyrgyrb1pzvwa6vzsf796hybw5g-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/m2d3w8i3xkngl9dnbmpliksrf3ih5dh5-nixos-test-driver-docker.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/20m00fr6jx57znjb4fm5lapq9qs1jbhb-vm-test-run-docker.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/20m00fr6jx57znjb4fm5lapq9qs1jbhb-vm-test-run-docker.drv’ failed
```
