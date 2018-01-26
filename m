From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyhomematic: init at 0.1.38
Date: Fri, 26 Jan 2018 16:57:28 +0000
Message-ID: <33862.r91901102@nixpkgs.nixlore.dev>
In-Reply-To: <33862@nixpkgs.nixlore.dev>
References: <33862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33862#pullrequestreview-91901102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
error: while evaluating ‘callPackageWith’ at /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/lib/customisation.nix:113:35, called from /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/pkgs/top-level/python-packages.nix:6159:17:
while evaluating ‘makeOverridable’ at /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/lib/customisation.nix:72:24, called from /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/lib/customisation.nix:117:8:
while evaluating anonymous function at /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/pkgs/development/python-modules/pyhomematic/default.nix:1:1, called from /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/lib/customisation.nix:74:12:
while evaluating ‘makeOverridablePythonPackage’ at /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/pkgs/top-level/python-packages.nix:40:37, called from /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/pkgs/development/python-modules/pyhomematic/default.nix:3:1:
while evaluating ‘makeOverridable’ at /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/lib/customisation.nix:72:24, called from /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/pkgs/top-level/python-packages.nix:42:12:
while evaluating anonymous function at /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/pkgs/development/interpreters/python/build-python-package.nix:26:1, called from /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/lib/customisation.nix:74:12:
while evaluating anonymous function at /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/pkgs/development/interpreters/python/mk-python-derivation.nix:14:1, called from /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-local/pkgs/development/interpreters/python/build-python-package.nix:43:4:
pyhomematic-0.1.37 not supported for interpreter python2.7
```
