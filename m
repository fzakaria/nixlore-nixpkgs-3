From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 17.11 -> 18.03
Date: Fri, 09 Mar 2018 20:15:08 +0000
Message-ID: <36688.c371933056@nixpkgs.nixlore.dev>
In-Reply-To: <36688@nixpkgs.nixlore.dev>
References: <36688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36688#issuecomment-371933056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36688&attempt_id=65c40653-a92f-4bb4-93a4-f38cffcdc81f)

Partial log (click to expand)
```
[31;1merror:[0m while evaluating the attribute 'buildInputs' of the derivation 'shotcut-18.03' at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'buildInputs' of the derivation 'mlt-6.6.0' at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'preConfigure' of the derivation 'opencv-3.4.1' at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating 'installExtraFiles' at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/pkgs/development/libraries/opencv/3.x.nix[0m:129:23, called from [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/pkgs/development/libraries/opencv/3.x.nix[0m:170:5:
while evaluating 'mapAttrsToList' at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/lib/attrsets.nix[0m:223:23, called from [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/pkgs/development/libraries/opencv/3.x.nix[0m:131:23:
while evaluating the attribute 'files' at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/pkgs/development/libraries/opencv/3.x.nix[0m:65:5:
ICV is not available for this platform (or not yet supported by this package)
```
