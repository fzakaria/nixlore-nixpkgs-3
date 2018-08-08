From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 0.11 -> 0.99
Date: Wed, 08 Aug 2018 09:05:35 +0000
Message-ID: <44663.c411338849@nixpkgs.nixlore.dev>
In-Reply-To: <44663@nixpkgs.nixlore.dev>
References: <44663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44663#issuecomment-411338849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44663&attempt_id=56b7cebc-bd5a-421f-995d-55e1a850176f)

Attempted: tests.xdg-desktop-portal

Partial log (click to expand)
```
cannot build derivation '/nix/store/mn3g5rbq3v16r5363hb8nan4w9wka1hq-etc.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/wmppv44pkjmm9wn35dhk3wmx13z1cmj2-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/550xclag2xqbrl0xppwhf9bnbfypn9nd-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rjjnv01bkhminl9iq76nsd58a70lrd5h-nixos-system-machine-18.09.git.aa37d95.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/3lqynaxsb1s57xg99c7s18w9nzg7w4yw-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jzps1v3v2bqral6b2l4ar1v58zi6yizs-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3m2lyd3h61krrfiy1pk47fpbkdayfxrj-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rxvy99xz06y1wbv1b1sdwcbyzdlxcnwj-nixos-test-driver-xdg-desktop-portal.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5xs5zgfhd5vrl861rzzlj403dzgdlwwn-vm-test-run-xdg-desktop-portal.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5xs5zgfhd5vrl861rzzlj403dzgdlwwn-vm-test-run-xdg-desktop-portal.drv' failed
```
