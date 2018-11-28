From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.frontc: 3.4 -> 3.4.1
Date: Wed, 28 Nov 2018 08:53:27 +0000
Message-ID: <51167.c442368382@nixpkgs.nixlore.dev>
In-Reply-To: <51167@nixpkgs.nixlore.dev>
References: <51167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51167#issuecomment-442368382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51167&attempt_id=82a23d91-071e-48d8-9d0b-5699e0c34327)

Attempted: libbap

Partial log (click to expand)
```
[ 55%] Updating X86GenDAGISel.inc...
[ 55%] Building X86GenFastISel.inc...
[ 55%] Updating X86GenFastISel.inc...
[ 55%] Building X86GenCallingConv.inc...
[ 55%] Updating X86GenCallingConv.inc...
[ 55%] Building X86GenSubtargetInfo.inc...
building of '/nix/store/68ks2xi46agjxg5cs5z0rhl5y7qa84js-llvm-3.8.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/rm1wcgijmk0n1n4kxyp1v4xm30lfk0v6-ocaml4.05.0-bap-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8g8qf227kfz35k4hh70bn0y0c8sdw0q8-libbap-master-2018-03-01.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8g8qf227kfz35k4hh70bn0y0c8sdw0q8-libbap-master-2018-03-01.drv' failed
```
