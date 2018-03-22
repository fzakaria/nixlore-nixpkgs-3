From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Thu, 22 Mar 2018 03:48:27 +0000
Message-ID: <32960.c375170745@nixpkgs.nixlore.dev>
In-Reply-To: <32960@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#issuecomment-375170745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32960&attempt_id=a2905308-b12d-4201-874f-0ad89fbb343c)

Attempted: tests.prosody

Partial log (click to expand)
```
cannot build derivation '/nix/store/vi474bxlvn3gbx31qk3gr00mz9v59pr8-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ppgznrpbc3i4xn5awrkwlccwkhpph4c7-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8f0isrfpn8czy3s1235imfv0vskp7nrk-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xc3wfiqx6bzy3kbs9k6mfg28f2x09szp-nixos-system-machine-18.09.git.7c6a649.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/fyb1d19dzwr5bbch54g7xl0hk1m53xsn-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b60sijvfh9im3w1qni4vx2jgnqghmg92-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rzclp0kfdiw0v3bgn8b9rjk0yrvj3wvm-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m4vp0cwqp7sx33ikrk2xpngskfn24799-nixos-test-driver-prosody.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nmpry9wcb8c5l3y0ij0g9zsc3p7bkaa8-vm-test-run-prosody.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nmpry9wcb8c5l3y0ij0g9zsc3p7bkaa8-vm-test-run-prosody.drv' failed
```
