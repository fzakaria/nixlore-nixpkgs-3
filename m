From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu_test: disable features that are not needed for tests (closure 641 -> 335.3M)
Date: Mon, 29 Oct 2018 16:16:37 +0000
Message-ID: <49403.c433974097@nixpkgs.nixlore.dev>
In-Reply-To: <49403@nixpkgs.nixlore.dev>
References: <49403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49403#issuecomment-433974097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49403&attempt_id=3877d7b4-8058-4a2e-a320-e7e8035efa31)

Attempted: qemu_test

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/bj6xlpiqcsf1ds5225fczhxyrriyqi47-qemu-host-cpu-only-for-vm-tests-3.0.0
checking for references to /build in /nix/store/bj6xlpiqcsf1ds5225fczhxyrriyqi47-qemu-host-cpu-only-for-vm-tests-3.0.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/bj6xlpiqcsf1ds5225fczhxyrriyqi47-qemu-host-cpu-only-for-vm-tests-3.0.0
```
