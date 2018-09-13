From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.3 -> 5.2.4
Date: Thu, 13 Sep 2018 18:48:49 +0000
Message-ID: <46617.c421112484@nixpkgs.nixlore.dev>
In-Reply-To: <46617@nixpkgs.nixlore.dev>
References: <46617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46617#issuecomment-421112484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46617&attempt_id=2061b99c-6422-4fd7-a53f-42e24e6a9844)

Attempted: tests.grafana

Partial log (click to expand)
```
cannot build derivation '/nix/store/67fi6rxlhnqn4wz2za4qj293hilslzwf-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/igqx4xibs79nii91968rckigf1pb17dd-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yl3fzzw2dhapsw57n5wlds7an87lnjbg-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mpchxgvfbykpk1qlfa5l021yhbjgwx01-nixos-system-machine-19.03.git.e0640da.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nn16vrdv18ggxafik4rdnxj245b2zgv3-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/51cxzmilc3k671wfiqysbkw3vq3045xv-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0dfg8z3i802c3zp02w3897mnxh2md948-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1n2k27ya992c2lc6wvk29wm8n7pay4li-nixos-test-driver-grafana.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/npys2b6bsb2758v8nz9lj2lgksbp426d-vm-test-run-grafana.drv': 1 dependencies couldn't be built
error: build of '/nix/store/npys2b6bsb2758v8nz9lj2lgksbp426d-vm-test-run-grafana.drv' failed
```
