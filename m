From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: Make systemd journals available from the host
Date: Sat, 13 Oct 2018 18:38:24 +0000
Message-ID: <47975.c429565304@nixpkgs.nixlore.dev>
In-Reply-To: <47975@nixpkgs.nixlore.dev>
References: <47975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47975#issuecomment-429565304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47975&attempt_id=7bd69aea-9ec6-4b2a-9035-e5b08c68bce4)

Attempted: tests.containers-tmpfs, tests.containers-imperative

The following builds were skipped because they don't evaluate on x86_64-linux: tests.containers-host

Partial log (click to expand)
```
cannot build derivation '/nix/store/wk56rc2fb3vh6arvnmi9pxr18kwr9nfv-nixos-test-driver-containers-tmpfs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8jzfpwqanhyia0922vcld4adbd5caxvf-vm-test-run-containers-tmpfs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z74vvfwnhd2lwqzh8n3if387m8bil5sn-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ciwx2x12as8b22kjwkjcqy9fxl94xzs8-nixos-system-machine-19.03.git.e174785.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gw1ff8l4nvvpiq26xcbbw2nrqa41v14q-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vmb2sddpjcgabi4c2q64v4dq7s8rvnw8-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/385ihkx22qh8qivfrig8vk4ml4dgnmgh-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5d55pqlj8mrs862kg2cc35jdj5xzw78w-nixos-test-driver-containers-imperative.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bp1i4zrlrcg1fss45rz9ldcfq9gywm42-vm-test-run-containers-imperative.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8jzfpwqanhyia0922vcld4adbd5caxvf-vm-test-run-containers-tmpfs.drv', '/nix/store/bp1i4zrlrcg1fss45rz9ldcfq9gywm42-vm-test-run-containers-imperative.drv' failed
```
