From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Fri, 10 Aug 2018 09:06:22 +0000
Message-ID: <44556.c412024221@nixpkgs.nixlore.dev>
In-Reply-To: <44556@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#issuecomment-412024221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44556&attempt_id=0e8f89f5-6c26-4983-9fba-31a322db268b)

Attempted: tests.certmgr.systemd, tests.certmgr.command

Partial log (click to expand)
```
cannot build derivation '/nix/store/g7zdr4scn3d2z2a50xmb0dglrkr4xp1j-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k1brark7avhlyfa9wjgfd8wyv2ypx3kf-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z447zilzdqr64zxymx2jzcdwxdzxf1k7-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8fpgfhvy64dr0mgfqhscyfpfags1hhlf-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qi3f68ci4qnxdq8vd89gp6vv6jn0m25z-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d1ad60c27qqhw5rvazdsm574j87vyyyh-nixos-test-driver-certmgr-command.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zw43nr06v25nzkagmb835lziy7640hxa-nixos-test-driver-certmgr-systemd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/slmynqbg7gmfwyhqaa7ixximq5c7bnd2-vm-test-run-certmgr-command.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y07n52mifs6rl412h6cqvsqgp28i2az0-vm-test-run-certmgr-systemd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/slmynqbg7gmfwyhqaa7ixximq5c7bnd2-vm-test-run-certmgr-command.drv', '/nix/store/y07n52mifs6rl412h6cqvsqgp28i2az0-vm-test-run-certmgr-systemd.drv' failed
```
