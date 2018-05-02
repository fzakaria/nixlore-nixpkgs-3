From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: sign kernel modules; add security.enforceModuleSignature option
Date: Wed, 02 May 2018 19:36:34 +0000
Message-ID: <39286.c386095281@nixpkgs.nixlore.dev>
In-Reply-To: <39286@nixpkgs.nixlore.dev>
References: <39286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39286#issuecomment-386095281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39286&attempt_id=bc2999ec-7705-4786-b1b6-1097ea63f652)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.kernel-signed-modules

Partial log (click to expand)
```
while evaluating the attribute 'drvPath' at [1m/var/lib/gc-of-borg/nix-test-rs-13/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-13/lib/customisation.nix[0m:179:13:
while evaluating the attribute 'drvPath' at [1m/var/lib/gc-of-borg/nix-test-rs-13/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-13/lib/customisation.nix[0m:146:13:
while evaluating the attribute 'buildCommand' of the derivation 'vm-test-run-kernel-signed-modules' at [1m/var/lib/gc-of-borg/nix-test-rs-13/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-13/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-test-driver-kernel-signed-modules' at [1m/var/lib/gc-of-borg/nix-test-rs-13/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-13/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-vm' at [1m/var/lib/gc-of-borg/nix-test-rs-13/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-13/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'perl' of the derivation 'nixos-system-machine-18.09.git.792cf77' at [1m/var/lib/gc-of-borg/nix-test-rs-13/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-13/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating 'concatMapStringsSep' at [1m/var/lib/gc-of-borg/nix-test-rs-13/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-13/lib/strings.nix[0m:64:33, called from [1m/var/lib/gc-of-borg/nix-test-rs-13/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-13/nixos/modules/system/activation/top-level.nix[0m:131:42:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-13/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-13/nixos/modules/system/activation/top-level.nix[0m:131:67, called from undefined position:
undefined variable 'perlPackages' at [1m/var/lib/gc-of-borg/nix-test-rs-13/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-13/nixos/modules/system/activation/top-level.nix[0m:131:113

```
