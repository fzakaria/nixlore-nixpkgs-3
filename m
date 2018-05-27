From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 15:48:14 +0000
Message-ID: <41118.c392341446@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392341446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=810181de-7d25-4c5d-a578-a146098121b8)

Attempted: python3.pkgs.libversion, python2.pkgs.rubymarshal, python3.pkgs.rubymarshal

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.libversion

Partial log (click to expand)
```
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/pkgs/development/python-modules/libversion/default.nix[0m:1:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/lib/customisation.nix[0m:74:12:
while evaluating 'makeOverridablePythonPackage' at [1m/var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/pkgs/top-level/python-packages.nix[0m:40:37, called from [1m/var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/pkgs/development/python-modules/libversion/default.nix[0m:3:1:
while evaluating 'makeOverridable' at [1m/var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/lib/customisation.nix[0m:72:24, called from [1m/var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/pkgs/top-level/python-packages.nix[0m:42:12:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/pkgs/development/interpreters/python/build-python-package.nix[0m:26:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/lib/customisation.nix[0m:74:12:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/pkgs/development/interpreters/python/mk-python-derivation.nix[0m:14:1, called from [1m/var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/pkgs/development/interpreters/python/build-python-package.nix[0m:43:4:
libversion-1.0.0 not supported for interpreter python2.7

/nix/store/bl9ar06vs3rdhys8wy7kaf7i3l06vapc-python3.6-libversion-1.0.0
/nix/store/pkp4kd37k42rprf1hzzgpszhmmp95dqn-python2.7-rubymarshal-1.0.3
/nix/store/kpj1fw4wpj9m360h354xwf880pahzvzz-python3.6-rubymarshal-1.0.3
```
