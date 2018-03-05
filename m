From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos home-assistant: a couple of fixes
Date: Mon, 05 Mar 2018 18:38:15 +0000
Message-ID: <36338.c370518818@nixpkgs.nixlore.dev>
In-Reply-To: <36338@nixpkgs.nixlore.dev>
References: <36338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36338#issuecomment-370518818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36338&attempt_id=646ed253-4be1-44e0-a947-4982ef8122d9)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/23q3zswz08ir5n5bj91i4q400im5nqb3-system-units.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/vfii6wdcmmkxbhwhjhk4wwfivawmhl74-user-units.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/pi9i6nh44hv2qh6c35hnlpb1fywgzdwp-etc.drv’: 7 dependencies couldn't be built
cannot build derivation ‘/nix/store/6nbx71ajg5z3z7k2qa9f14rmg8dx0vks-nixos-system-hass-18.03.git.c3b6b9d.drv’: 9 dependencies couldn't be built
cannot build derivation ‘/nix/store/cc85478xrkakhgv7vxn2zzcldq2s2f8g-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1qv7kzd0pgkvi2j1ircww08hr4q83mp1-run-nixos-vm.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/j42v9vq5hmm6lxfhm362l1lh64isn8zp-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/33ac1mzsrnalq02dq167ylskl7v741jj-nixos-test-driver-home-assistant.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/52wq9r9brmk7815zv0ci4bij2dgp46ba-vm-test-run-home-assistant.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/52wq9r9brmk7815zv0ci4bij2dgp46ba-vm-test-run-home-assistant.drv’ failed
```
