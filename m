From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Tue, 11 Sep 2018 12:27:48 +0000
Message-ID: <45644.c420256087@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#issuecomment-420256087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45644&attempt_id=cdd05950-7bfb-4eca-b826-e289ad6f017a)

Attempted: python3.pkgs.eth-hash, python3.pkgs.eth-typing, python3.pkgs.eth-utils

The following builds were skipped because they don't evaluate on x86_64-darwin: pythob2.pkgs.eth-hash, python2.pkgs.eth-typing, python2.pkgs.eth-utils

Partial log (click to expand)
```
while evaluating anonymous function at /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/development/python-modules/eth-hash/default.nix:1:1, called from /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix:69:12:
while evaluating 'makeOverridablePythonPackage' at /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/top-level/python-packages.nix:40:37, called from /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/development/python-modules/eth-hash/default.nix:3:1:
while evaluating 'makeOverridable' at /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix:67:24, called from /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/top-level/python-packages.nix:42:12:
while evaluating anonymous function at /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/development/interpreters/python/build-python-package.nix:27:1, called from /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix:69:12:
while evaluating anonymous function at /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/development/interpreters/python/mk-python-derivation.nix:15:1, called from /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/development/interpreters/python/build-python-package.nix:44:4:
eth-hash-0.1.4 not supported for interpreter python2.7

/nix/store/sxh6s4d9pghxp8jr3qzybfsqrh37ba4q-python3.6-eth-hash-0.1.4
/nix/store/5q0a18fy1kkm7hh8hnv3kmp9jfkfy3qr-python3.6-eth-typing-1.1.0
/nix/store/vh7di2czkif07fnycf6iqi3ir2sv14is-python3.6-eth-utils-1.2.0
```
