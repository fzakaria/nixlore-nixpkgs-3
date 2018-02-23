From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcp: 4.3.4 -> 4.3.6
Date: Fri, 23 Feb 2018 18:50:28 +0000
Message-ID: <33620.c368103564@nixpkgs.nixlore.dev>
In-Reply-To: <33620@nixpkgs.nixlore.dev>
References: <33620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33620#issuecomment-368103564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33620&attempt_id=578db77d-f88e-49f2-bb27-3a079c7111a1)

Partial log (click to expand)
```
cannot build derivation '/nix/store/kvyydbivbwicsnr1f3iwqncmg0xcar75-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3bl0j9z9y03x1dpawnynwb1y865bxz3n-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l8bb9qbihnbvaxm9na2prg4adf55lygd-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ng3b59a2a5whm2axsvqs6wi048v0vcka-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cn5ambivj016sqsbc0d7ainx4yqr3h5x-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hb5bs11i6xxs1sks1dbf54cicgcm5jxa-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kzv7l5pmjik3ggiamxrc7b27pmblb2q5-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vpaxpyj3p7sj7ac234qp6c329yhwjzny-nixos-test-driver-ipv6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9qa113yswkp1bwbwhq8g0bwfyss4c35s-vm-test-run-ipv6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9qa113yswkp1bwbwhq8g0bwfyss4c35s-vm-test-run-ipv6.drv' failed
```
