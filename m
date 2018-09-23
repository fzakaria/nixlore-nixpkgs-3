From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Sun, 23 Sep 2018 14:21:30 +0000
Message-ID: <47159.c423820122@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-423820122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47159&attempt_id=51551fc7-c126-4a27-a56d-687df299ebd5)

Attempted: tests.nextcloud

Partial log (click to expand)
```
cannot build derivation '/nix/store/bpi99khc6zcsrgnlkpys94qj7v2mszan-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/991y23jvs92cwwmkgzbmc7sqvlw4r6wr-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r5i8wrm2yzn5irk8n2br1l5zlvvzpjvg-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vk9plkimifk8ysnv9126l9qcsl55j6x1-nixos-system-nextcloud-19.03.git.5149f62.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/iyihfnfhcd1dl3mzcl7iv0rdzfhn0c18-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bnipz4685i1r5kbak5nzizsymia57zhf-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p3mdmysdhskwzq6c8l3kz3xyaygzqflm-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5rirrjjrf4gdhkl91wkl4lsz8cjs4yy2-nixos-test-driver-nextcloud.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q29rf7gyla6maf6gamr1bmxp8v2f0rvl-vm-test-run-nextcloud.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q29rf7gyla6maf6gamr1bmxp8v2f0rvl-vm-test-run-nextcloud.drv' failed
```
