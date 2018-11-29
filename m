From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ase: 3.16.2 -> 3.17.0
Date: Thu, 29 Nov 2018 13:55:15 +0000
Message-ID: <50645.c442841601@nixpkgs.nixlore.dev>
In-Reply-To: <50645@nixpkgs.nixlore.dev>
References: <50645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50645#issuecomment-442841601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50645&attempt_id=346929c2-a452-4727-8b0a-8cefa2d10835)

Attempted: python3Packages.dftfit

The following builds were skipped because they don't evaluate on x86_64-linux: python2Packages.dftfit

Partial log (click to expand)
```
             ^~~~~~~~~~~~~
             curexc_traceback
error: command 'gcc' failed with exit status 1
builder for '/nix/store/8iw3x4x13gm685kc1r34bbqdi9cx89y8-python3.7-ruamel.yaml-0.15.35.drv' failed with exit code 1
cannot build derivation '/nix/store/jbvgs6vkf5ky0cydz8ygjzx61lgyb21c-python3.7-monty-1.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/04x9mqxjqvljhv5cknb1y1yikm4ayga7-python3.7-pymatgen-2018.9.30.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h2zs4n6625sqscagvfz9ykrl75c86pj6-python3.7-lammps-cython-0.5.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7sfx12rbhbq60sv5h0ffpxy460wlixgd-python3.7-pymatgen-lammps-0.4.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0rj1paiy3immyzcs07g36c4yhi50524z-python3.7-dftfit-0.4.22.drv': 4 dependencies couldn't be built
error: build of '/nix/store/0rj1paiy3immyzcs07g36c4yhi50524z-python3.7-dftfit-0.4.22.drv' failed
```
