From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fwupd: 1.0.5 update & cleanups
Date: Sun, 18 Feb 2018 16:01:29 +0000
Message-ID: <35065.c366526069@nixpkgs.nixlore.dev>
In-Reply-To: <35065@nixpkgs.nixlore.dev>
References: <35065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35065#issuecomment-366526069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35065&attempt_id=ab9207d7-4e9d-4087-89b2-e7ff34748276)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/7mljlals6v20ykamas4sf1qam03yi8hy-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2il4pvfybmjh87hhfcd8j1r0wp0yrbnn-stage-1-init.sh.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zgwszky22wl1l4bw22x60rjjyw87m83d-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4wvj2xjwf3fqfxdmq587rpd1sw5mdm47-nixos-system-machine-18.03.git.332dd2d.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/jgp8i3wwg1h2pqjdaprhi87r5p8bdk22-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/76b48wkssrcx0h78ax2bhsw5nsqbg652-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/98pjzsf81wjkkbsz9707231agvmvy67g-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/wyg4k263xs057jxzzy3crw5cww3f1dgn-nixos-test-driver-fwupd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/7drf7ka6245xpr4n4xirfx30c8gnc24v-vm-test-run-fwupd.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7drf7ka6245xpr4n4xirfx30c8gnc24v-vm-test-run-fwupd.drv’ failed
```
