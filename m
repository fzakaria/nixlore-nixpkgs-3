From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] qemu: 2.11.1 -> 2.11.2
Date: Thu, 16 Aug 2018 21:26:41 +0000
Message-ID: <45136.c413689869@nixpkgs.nixlore.dev>
In-Reply-To: <45136@nixpkgs.nixlore.dev>
References: <45136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45136#issuecomment-413689869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45136&attempt_id=aad4e3e1-1d39-426c-89f4-a3a5cf3015d6)

Attempted: tests.simple

Partial log (click to expand)
```
  CC      hw/char/cmsdk-apb-uart.o
  CC      hw/char/imx_serial.o
  CC      hw/core/qdev.o
building of '/nix/store/vg750zpnpmx6njhvrynl4wm9g4sfrpih-qemu-host-cpu-only-for-vm-tests-2.11.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6izfdzkv2wy60wwq38xm5yr3qbvhash9-nixos-test-driver.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gv4w3i96034i88xcdkj0azmgxc8ivzk0-run-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ksm7wqkg3w35v45v1vcdrgahac5k9qaq-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dchrivns3kl65crdqd3mbq0dxjxnshx0-nixos-test-driver-simple.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1aaxyqq9bf3ps9h0s2if382mlg8rdwdj-vm-test-run-simple.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1aaxyqq9bf3ps9h0s2if382mlg8rdwdj-vm-test-run-simple.drv' failed
```
