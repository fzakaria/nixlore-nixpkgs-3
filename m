From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "unixtools: link instead of copying"
Date: Tue, 17 Jul 2018 19:18:28 +0000
Message-ID: <43683.c405697290@nixpkgs.nixlore.dev>
In-Reply-To: <43683@nixpkgs.nixlore.dev>
References: <43683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43683#issuecomment-405697290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43683&attempt_id=f8d260ae-664c-4448-8056-2bfef60239e6)

Attempted: tests.bind

Partial log (click to expand)
```
cannot build derivation '/nix/store/mx32lyal937p72cab3aks6lj9rl39j7a-user-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/h5dyw9bn5yb1g0x3jmpv5nz8adjidghc-etc.drv': 6 dependencies couldn't be built
building '/nix/store/804rgrdwzqbm3qz361bprs0px75591mv-install-grub.sh.drv'...
cannot build derivation '/nix/store/f58jfz2ydd10xffldfgwllks4100hafp-nixos-system-machine-18.09.git.1af33e1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lxk8qv4wd906fvl3ajhxwkdg31qlg4db-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3b4p12pq6463r55hbdxyw34j48130g14-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/k5hl19d7mrg859nsly9y6sv8n3xrwx6q-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b5j00glfsnssjxj49hi9mxgq7k21jif0-nixos-test-driver-bind.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f625h5r9c7i1d6gk4avsv5sw16pk0ysj-vm-test-run-bind.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f625h5r9c7i1d6gk4avsv5sw16pk0ysj-vm-test-run-bind.drv' failed
```
