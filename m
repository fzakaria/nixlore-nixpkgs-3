From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kerberos_server: allow choosing MIT or Heimdal
Date: Mon, 16 Jul 2018 12:40:58 +0000
Message-ID: <31832.c405234241@nixpkgs.nixlore.dev>
In-Reply-To: <31832@nixpkgs.nixlore.dev>
References: <31832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31832#issuecomment-405234241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31832&attempt_id=5228ca4b-da47-4fd6-89ca-668ee1712817)

Attempted: tests.kerberos.mit, tests.kerberos.heimdal

Partial log (click to expand)
```
cannot build derivation '/nix/store/74xc1gwm6l5vvzgbarpbb6zx2xcfmixm-nixos-test-driver-kerberos_server-mit.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gi3iv9mxz1j2sijwx75jy25gk9a8d9mw-vm-test-run-kerberos_server-mit.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zav720dlqlfrnvjfg61zgpsym70y45nb-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2cwg3k57jdw1v9q0hjdarqbdjjb0cbfq-nixos-system-machine-18.09.git.729b9e6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bl1k7ggs96s8wj8z8qa1348rcjypsnfb-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a4l0rk0j522v0ibxbmskdsncrb98c7q9-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hyfjz4q1fnqkz0cdsv8gkilh9fhjf3d0-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2mf396p51gznxf3dz7h1gyamvw3qdkkl-nixos-test-driver-kerberos_server-heimdal.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q43zw0p7gw9w6x88cs54gmqza8gndw1q-vm-test-run-kerberos_server-heimdal.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gi3iv9mxz1j2sijwx75jy25gk9a8d9mw-vm-test-run-kerberos_server-mit.drv', '/nix/store/q43zw0p7gw9w6x88cs54gmqza8gndw1q-vm-test-run-kerberos_server-heimdal.drv' failed
```
