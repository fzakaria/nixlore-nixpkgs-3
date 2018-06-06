From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.h5py: 2.7.1 -> 2.8.0
Date: Wed, 06 Jun 2018 14:02:43 +0000
Message-ID: <41581.c395079756@nixpkgs.nixlore.dev>
In-Reply-To: <41581@nixpkgs.nixlore.dev>
References: <41581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41581#issuecomment-395079756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41581&attempt_id=93c2adc6-0c1c-43cb-a499-41e82acb0e4b)

Attempted: pythonPackages.h5py, python3Packages.h5py

Partial log (click to expand)
```
./h5py/api_types_ext.pxd: cannot find cimported module 'mpi4py.MPI'
/build/h5py-2.8.0/h5py/h5p.pyx: cannot find cimported module 'mpi4py.libmpi'
/build/h5py-2.8.0/h5py/h5p.pyx: cannot find cimported module 'mpi4py.mpi_c'
....................................s................x.........................s.........................................x....................................s...s......ss.........................sss.....................................................ss....................ssssss...................................................................x....x.........................x......x.................................................ssss.....s............
----------------------------------------------------------------------
Ran 457 tests in 0.676s

OK (skipped=22, expected failures=6)
/nix/store/66qzf441sb63nnfq8jv5lf4prm4qsj5z-python2.7-h5py-2.8.0
/nix/store/vw4mds5q0d957acwjssvfwnm1bfiz8ji-python3.6-h5py-2.8.0
```
