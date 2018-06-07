From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.h5py: 2.7.1 -> 2.8.0
Date: Thu, 07 Jun 2018 11:49:09 +0000
Message-ID: <41581.c395392405@nixpkgs.nixlore.dev>
In-Reply-To: <41581@nixpkgs.nixlore.dev>
References: <41581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41581#issuecomment-395392405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41581&attempt_id=fe28ae06-34ba-4c72-8a04-e86088cfc77e)

Attempted: pythonPackages.h5py, python3Packages.h5py

Partial log (click to expand)
```
./h5py/api_types_ext.pxd: cannot find cimported module 'mpi4py.MPI'
/private/tmp/nix-build-python3.6-h5py-2.8.0.drv-0/h5py-2.8.0/h5py/h5p.pyx: cannot find cimported module 'mpi4py.libmpi'
/private/tmp/nix-build-python3.6-h5py-2.8.0.drv-0/h5py-2.8.0/h5py/h5p.pyx: cannot find cimported module 'mpi4py.mpi_c'
.....................................................x.........................s.........................................x....................................s...s......ss.......................................................................................................ssssss...................................................................x....x.........................x......x.................................................ssss.....s............
----------------------------------------------------------------------
Ran 457 tests in 0.605s

OK (skipped=16, expected failures=6)
/nix/store/fh3rafkb5m1jzlkzgn5adk2ww8y0072c-python2.7-h5py-2.8.0
/nix/store/d5lkd0gjrch95vd75nf3c84zycj06b95-python3.6-h5py-2.8.0
```
