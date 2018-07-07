From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Sat, 07 Jul 2018 04:07:32 +0000
Message-ID: <43127.c403186857@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-403186857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43127&attempt_id=68ca6cfa-6aca-4ceb-b2fb-7e26a3c273fa)

Attempted: tests.udisks2

Partial log (click to expand)
```
cannot build derivation '/nix/store/gfmhivp60rp3fn7ywzvwhyqc4p4v826a-system-units.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/g1ms5adgm4p0yqb6hacicdi4jrnpnxgp-user-units.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b05pbck6zfk2l0nabfpycx9gi385h15v-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rxd9y64nrrxkrl3pdgk23d2qcqydym8j-nixos-system-machine-18.09.git.d3c833d.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wz4s30dv7dkbvpxp1zn48nswahdh6lv7-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bf01n8qy0qjb1azv6pn5kmw4zsp0bral-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9x9m9b0zwrynshybj41bbxl9jkn4ykg7-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vmim7qkmxq47g9ki1p1w9qav98ackjm0-nixos-test-driver-udisks2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i2fz2nl0bcknk5i1gpix3gl8v6w5ls2x-vm-test-run-udisks2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/i2fz2nl0bcknk5i1gpix3gl8v6w5ls2x-vm-test-run-udisks2.drv' failed
```
