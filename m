From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Thu, 01 Mar 2018 07:54:16 +0000
Message-ID: <36108.c369506552@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-369506552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=82bb09bb-5212-4bf1-9744-65b1cdbfb0eb)

Partial log (click to expand)
```
while evaluating 'getOutput' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/attrsets.nix[0m:450:23, called from undefined position:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/stdenv/generic/make-derivation.nix[0m:111:17, called from undefined position:
while evaluating 'callPackageWith' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/customisation.nix[0m:113:35, called from [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/top-level/python-packages.nix[0m:431:13:
while evaluating 'makeOverridable' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/customisation.nix[0m:72:24, called from [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/development/python-modules/aiohttp/default.nix[0m:1:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/customisation.nix[0m:74:12:
while evaluating 'makeOverridablePythonPackage' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/top-level/python-packages.nix[0m:40:37, called from [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/development/python-modules/aiohttp/default.nix[0m:16:1:
while evaluating 'makeOverridable' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/customisation.nix[0m:72:24, called from [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/top-level/python-packages.nix[0m:42:12:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/development/interpreters/python/build-python-package.nix[0m:26:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/customisation.nix[0m:74:12:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/development/interpreters/python/mk-python-derivation.nix[0m:14:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/development/interpreters/python/build-python-package.nix[0m:43:4:
aiohttp-3.0.1 not supported for interpreter python2.7
```
