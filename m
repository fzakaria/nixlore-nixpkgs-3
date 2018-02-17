From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fwupd: 1.0.5 update & cleanups
Date: Sat, 17 Feb 2018 03:43:59 +0000
Message-ID: <35065.c366413727@nixpkgs.nixlore.dev>
In-Reply-To: <35065@nixpkgs.nixlore.dev>
References: <35065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35065#issuecomment-366413727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35065&attempt_id=aceb9208-969f-4fe9-9c3c-4de5c3c65852)

Partial log (click to expand)
```
cannot build derivation '/nix/store/8vg4ywziimzq4cx2j55qfmdr5l8qsi83-system-units.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ifgcaszv0bzwx44q41rry2sxgq7b4x1f-user-units.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m9ybxky5195id7dq9943vilzlam4x2w3-etc.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/gl8x3vhvzfz78lg8d18im0g5k6d29qpl-nixos-system-machine-18.03.git.035a039.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xnbvmlnplxarfac5awfz6ry5l4nx2lfb-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5534fyn0h97n7v79y2jbvf8s52yymh2j-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k1r3gkrlv9ka6plpgysfk18993lbjjb4-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sr01m4zmh2bigdxdk802fii4h0w9f9xi-nixos-test-driver-fwupd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zvfswpnk6h1plqmrl25ayqaj4yhx91vf-vm-test-run-fwupd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zvfswpnk6h1plqmrl25ayqaj4yhx91vf-vm-test-run-fwupd.drv' failed
```
