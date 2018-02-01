From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postfix: 3.2.3 -> 3.2.5 and correct license
Date: Thu, 01 Feb 2018 04:44:26 +0000
Message-ID: <34479.c362156991@nixpkgs.nixlore.dev>
In-Reply-To: <34479@nixpkgs.nixlore.dev>
References: <34479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34479#issuecomment-362156991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34479&attempt_id=none)

Partial log (click to expand)
```
  CC      aarch64-softmmu/hw/arm/xlnx-ep108.o
  CC      aarch64-softmmu/hw/arm/fsl-imx25.o
  CC      aarch64-softmmu/hw/arm/imx25_pdk.o
  LINK    ppc64abi32-linux-user/qemu-ppc64abi32
  CC      arm-softmmu/gdbstub-xml.o
building of '/nix/store/8ajd7n9qp21ljy10y92qnfczmq0ygx52-qemu-2.9.1.drv' timed out after 3200 seconds
cannot build derivation '/nix/store/ivqw2q2jgzjvfps1gmxxp7qzhznr1ypg-nixos-test-driver.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7fmx995f2zxph3nqwjnscrq9ykp1z8b9-nixos-test-driver-dovecot.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wznx42fnfhif5b3n6n9vfp96randw8jf-vm-test-run-dovecot.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wznx42fnfhif5b3n6n9vfp96randw8jf-vm-test-run-dovecot.drv' failed
```
