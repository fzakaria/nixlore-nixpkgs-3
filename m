From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix broken modules, disable dsos
Date: Sat, 17 Feb 2018 07:31:26 +0000
Message-ID: <34580.c366423798@nixpkgs.nixlore.dev>
In-Reply-To: <34580@nixpkgs.nixlore.dev>
References: <34580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34580#issuecomment-366423798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34580&attempt_id=463c6561-1de4-4459-a915-9c8ef4f8ff02)

Partial log (click to expand)
```
********************************************************************************
Executing cythonize()
/tmp/nix-build-python3.6-h5py-2.7.1.drv-0/h5py-2.7.1/h5py/h5p.pyx: cannot find cimported module 'mpi4py.mpi_c'
....................................s................x.........................s.........................................x....................................s....................................ss.....................................................ss...................ssssss.................................................................x....x........................x.....x.................................................ssss..............
----------------------------------------------------------------------
Ran 446 tests in 0.709s

OK (skipped=17, expected failures=6)
/nix/store/rlrdq6k2vj7h4r7r0dalllsk66d39d59-openmpi-3.0.0
/nix/store/p63dminb4g3zavwg4axbx7wscy4qfv8d-python3.6-h5py-2.7.1
```
