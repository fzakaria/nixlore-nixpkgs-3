From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos home-assistant: a couple of fixes
Date: Sun, 18 Mar 2018 14:15:21 +0000
Message-ID: <36338.c374002573@nixpkgs.nixlore.dev>
In-Reply-To: <36338@nixpkgs.nixlore.dev>
References: <36338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36338#issuecomment-374002573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36338&attempt_id=b0b103d8-313e-400a-a0f3-c704cd018418)

Attempted: tests.home-assistant

Partial log (click to expand)
```
cannot build derivation '/nix/store/60kx0617ci48yw7yk24rv90ij8l9qdvy-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bwb0c5lsf2sbzbw1n7r54r97yqsca6mh-system-units.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/sj5dxx4pp76hr161w7bsab65vvy57jdq-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/l4150l1hjc91fd49wbzyci1cyllzp94i-nixos-system-hass-18.09.git.f9f4a0d.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kfmdnwwv17v8897y47n28zqcj3bc7fgh-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kybl9g1sscnhm5yhcchnk0077ba16qb2-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1r5hvfyss8lncb8fgs826aayv6v65w9y-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gxd8h6r8ghkwa4dp2fxswp5kqbf0dj8s-nixos-test-driver-home-assistant.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sk5mhd8l0qf0qf3wbvi2chv5vz9lm7rh-vm-test-run-home-assistant.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sk5mhd8l0qf0qf3wbvi2chv5vz9lm7rh-vm-test-run-home-assistant.drv' failed
```
