From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix broken modules, disable dsos
Date: Sat, 17 Feb 2018 07:19:01 +0000
Message-ID: <34580.c366423259@nixpkgs.nixlore.dev>
In-Reply-To: <34580@nixpkgs.nixlore.dev>
References: <34580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34580#issuecomment-366423259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34580&attempt_id=2802fc79-d41e-4f88-a697-55ffe73cdf2d)

Partial log (click to expand)
```
********************************************************************************
Executing cythonize()
/private/tmp/nix-build-python3.6-h5py-2.7.1.drv-0/h5py-2.7.1/h5py/h5p.pyx: cannot find cimported module 'mpi4py.mpi_c'
.....................................................x.........................s.........................................x....................................s................................................................................................................ssssss.................................................................x....x........................x.....x.................................................ssss..............
----------------------------------------------------------------------
Ran 446 tests in 0.599s

OK (skipped=12, expected failures=6)
/nix/store/l4z61im6qi935wz01d9pwpfr278hpzd1-openmpi-3.0.0
/nix/store/d8ivrx7afbw5cig4hk952w8gx3iyf4xy-python3.6-h5py-2.7.1
```
