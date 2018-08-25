From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] material science packages (init and update): lammps, python - ase, pymatgen-lammps, lammps-cython, dftfit
Date: Sat, 25 Aug 2018 17:51:22 +0000
Message-ID: <44752.c415985880@nixpkgs.nixlore.dev>
In-Reply-To: <44752@nixpkgs.nixlore.dev>
References: <44752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44752#issuecomment-415985880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44752&attempt_id=79f60ad7-c5b2-4ce2-9dba-6ee1d820bccd)

Attempted: python.pkgs.docutils, python3.pkgs.docutils, python.pkgs.pathlib, python.pkgs.statistics, python3.pkgs.statistics

The following builds were skipped because they don't evaluate on x86_64-darwin: python3.pkgs.pathlib

Partial log (click to expand)
```
cannot build derivation '/nix/store/6vbxb4lkxq1wzxqsh5pr60aw282q3z1j-python2.7-bootstrapped-pip-18.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cwah35j710r04fjbxgc22cwsazrfqyzd-python3.6-bootstrapped-pip-18.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cnzxqap2vxxzjncdmanadbfb0xf6dwij-python2.7-setuptools-40.2.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mx3npln0gi299f30c77z8gqd58m0rfv7-python3.6-setuptools-40.2.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l1340102mhicwhgfww0nnz0vpnrdvpky-python2.7-docutils-0.14.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/3jrqls5b4b317l6qcqpgabjya2p8qmfc-python2.7-pathlib-1.0.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/88v9mm1488qqyisi2lz9q6kqiff84g57-python3.6-docutils-0.14.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/pjiaf1yinzj6h1yyjckjf72pbach1h8n-python2.7-statistics-1.0.3.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/qslzyaixy609asqs1ql10b1wkgvx9n88-python3.6-statistics-1.0.3.5.drv': 8 dependencies couldn't be built
error: build of '/nix/store/3jrqls5b4b317l6qcqpgabjya2p8qmfc-python2.7-pathlib-1.0.1.drv', '/nix/store/88v9mm1488qqyisi2lz9q6kqiff84g57-python3.6-docutils-0.14.drv', '/nix/store/l1340102mhicwhgfww0nnz0vpnrdvpky-python2.7-docutils-0.14.drv', '/nix/store/pjiaf1yinzj6h1yyjckjf72pbach1h8n-python2.7-statistics-1.0.3.5.drv', '/nix/store/qslzyaixy609asqs1ql10b1wkgvx9n88-python3.6-statistics-1.0.3.5.drv' failed
```
