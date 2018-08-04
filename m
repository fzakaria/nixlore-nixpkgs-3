From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simp_le: use python3Packages
Date: Sat, 04 Aug 2018 23:08:13 +0000
Message-ID: <44476.c410483505@nixpkgs.nixlore.dev>
In-Reply-To: <44476@nixpkgs.nixlore.dev>
References: <44476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44476#issuecomment-410483505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44476&attempt_id=202303f8-99f2-4cd5-97da-f6c9ddb35ea4)

Attempted: tests.acme

Partial log (click to expand)
```
cannot build derivation '/nix/store/l5nmpgldxl5ppbjszqb2h7y0y4af9ksj-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/84alxldbsh1qd5cbsykgj73vn75prinp-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a63ki6g21827synbnl3mf0r0j952h18m-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d91qnzrisa7vfwwrjl409xhykhhrbn88-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gi9gpw7j94a71s4nq52wfgjwkam31fa1-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i8x2r954mzdqnh2jkg9mr286hwddzcsq-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x57ca9zax2vww0nisvhyx2bjg7s6y235-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pfgd5w7vxjbwja21jzj2vxln3n4j03i2-nixos-test-driver-acme.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8jiv54gczr431bgb1dhixsw38pl03xjq-vm-test-run-acme.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8jiv54gczr431bgb1dhixsw38pl03xjq-vm-test-run-acme.drv' failed
```
