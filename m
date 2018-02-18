From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: test MQTT configuration
Date: Sun, 18 Feb 2018 15:31:36 +0000
Message-ID: <35084.c366524100@nixpkgs.nixlore.dev>
In-Reply-To: <35084@nixpkgs.nixlore.dev>
References: <35084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35084#issuecomment-366524100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35084&attempt_id=c4643156-41c3-4a11-a3b5-35aa4b1a624b)

Partial log (click to expand)
```
building '/nix/store/hhfpr60ff368cn3ym8h06mdj0cssp4ys-stage-1-init.sh.drv'...
building '/nix/store/1463h2j6lcdjbxp01z5gh2lhzi112j65-initrd.drv'...
37863 blocks
cannot build derivation '/nix/store/1893hvl4jibdd1x57x2i427645m2rnbb-nixos-system-hass-18.03.git.21cff29.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/96v3ym3n0ywz1f5lw9cp959s19b7zay8-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fhlpswid2papzrhrd2mmvh3c1r0q1vsy-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dgyndhdq38q342q2vbw8rsxszrz8dlpi-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bf01x8nnldl61zqr4qd7zld2alg71a4k-nixos-test-driver-home-assistant.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h9ppy1416xnq34yvbvrkws2x8zwydrp1-vm-test-run-home-assistant.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h9ppy1416xnq34yvbvrkws2x8zwydrp1-vm-test-run-home-assistant.drv' failed
```
