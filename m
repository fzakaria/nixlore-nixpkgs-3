From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fiona: Fix darwin build
Date: Sun, 09 Sep 2018 20:39:35 +0000
Message-ID: <46435.c419743419@nixpkgs.nixlore.dev>
In-Reply-To: <46435@nixpkgs.nixlore.dev>
References: <46435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46435#issuecomment-419743419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46435&attempt_id=25fd9cc6-7398-4017-a5f9-c68015e7221c)

Attempted: python27Packages.fiona, python36Packages.fiona

Partial log (click to expand)
```
     HDFLIBAPI int32 HCPread
               ^~~~~
/build/hdf-4.2.14/hdf/src/tbbt.h:255:11: error: unknown type name 'VOIDP'
 HDFLIBAPI VOIDP       tbbtrem
           ^~~~~
building of '/nix/store/k2n0n7sfk1cz5qjj80adqx82sr67frm3-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6crj09pvjs4qlmaki552jwq2xb86z5jh-gdal-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mdjgfvxp68r4niqyl9yiw85x5g2bwn2y-python2.7-Fiona-1.7.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f184q70x1mqrrck66i56wl4r97y78qc0-python3.6-Fiona-1.7.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f184q70x1mqrrck66i56wl4r97y78qc0-python3.6-Fiona-1.7.13.drv', '/nix/store/mdjgfvxp68r4niqyl9yiw85x5g2bwn2y-python2.7-Fiona-1.7.13.drv' failed
```
