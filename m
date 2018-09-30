From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Replace several activation script snippets with declarative configuration
Date: Sun, 30 Sep 2018 19:54:04 +0000
Message-ID: <47563.c425746928@nixpkgs.nixlore.dev>
In-Reply-To: <47563@nixpkgs.nixlore.dev>
References: <47563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47563#issuecomment-425746928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47563&attempt_id=05058db0-409e-478d-a1d3-f95996a17374)

Attempted: tests.boot.netboot

The following builds were skipped because they don't evaluate on aarch64-linux: tests.boot.biosCdrom, tests.boot.uefiUsb

Partial log (click to expand)
```
building '/nix/store/012672nrqa16d0a92v194siirza1m9y0-vm-test-run-boot-netboot.drv'...
running the VM test script
machine: starting vm
machine# qemu-system-aarch64: -enable-kvm: No machine specified, and there is no default
machine# Use -machine help to list supported machines
error: QEMU died prematurely
Died at /nix/store/315069h7r2ph5j9qkdgf1mg6xp9jfvkh-nixos-test-driver/bin/.nixos-test-driver-wrapped line 112.
cleaning up
builder for '/nix/store/012672nrqa16d0a92v194siirza1m9y0-vm-test-run-boot-netboot.drv' failed with exit code 4
error: build of '/nix/store/012672nrqa16d0a92v194siirza1m9y0-vm-test-run-boot-netboot.drv' failed
```
