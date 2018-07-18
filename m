From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 3.2.8 -> 3.2.9
Date: Wed, 18 Jul 2018 20:03:17 +0000
Message-ID: <43690.c406056657@nixpkgs.nixlore.dev>
In-Reply-To: <43690@nixpkgs.nixlore.dev>
References: <43690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43690#issuecomment-406056657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43690&attempt_id=10b41b9e-e5f6-47a5-aaa3-bfe232fe3af6)

Attempted: tests.osquery

Partial log (click to expand)
```
cannot build derivation '/nix/store/sb4qk1n5s6svw6wxh6kngdard4p0b28l-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/2ajz4k0ayk6pffqgapk8jmjhhc280mri-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wlvdn3jh8cn36zpb2smdn66g28d3azzi-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/2vs702r2jysd4bd0sg31cwa15valdghb-nixos-system-machine-18.09.git.45edb22.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6lqihmyrx49zn2rmah5x6mx3y1szcclf-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8hd901ahkk2i98f4i9p3m3x5788mi4gn-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v7fa3gxkl46xfm8fc7gc5rcdhpmzy01n-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3gf9ghcai9nbqpzvrrnrhf8rjpvvfkfw-nixos-test-driver-osquery.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/na8466gpfhlndvmzzrihx55fryfk75mr-vm-test-run-osquery.drv': 1 dependencies couldn't be built
error: build of '/nix/store/na8466gpfhlndvmzzrihx55fryfk75mr-vm-test-run-osquery.drv' failed
```
