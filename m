From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shiny Server package, module and test
Date: Fri, 08 Dec 2017 00:51:26 +0000
Message-ID: <31872.r82041280@nixpkgs.nixlore.dev>
In-Reply-To: <31872@nixpkgs.nixlore.dev>
References: <31872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31872#pullrequestreview-82041280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
cannot build derivation ‘/nix/store/lbnrr6f9710irwszbszzzhmzvmrkz0ds-unit-shiny-server.service.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/iqh26djgpq1znlxk7xzqdwc1hp00bc1k-system-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kcb619x4ffmwvamkvw7y1hr119c1fk4z-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jn41z2jx2kmkzr8sdc5dp1zjkwyhrhg9-nixos-system-machine-18.03.git.4719831.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/m0y2ncm70rpfsn6qfqj3ghybnvlv9zx8-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/avihzg7142kz6kpaba1lhbaq020rhsb0-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/jah9ckzs348r5rifsnqjxk73aj1q8yhs-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/gwmbnwfhh0rk5pbar7ms5cav9x48lhd1-nixos-test-driver-shiny-server.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/9al9fwh8qga8q5csy2bayii9v9a2vkb4-vm-test-run-shiny-server.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/9al9fwh8qga8q5csy2bayii9v9a2vkb4-vm-test-run-shiny-server.drv’ failed
```
