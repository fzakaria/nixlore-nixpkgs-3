From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix broken modules, disable dsos
Date: Sat, 17 Feb 2018 07:52:52 +0000
Message-ID: <34580.c366424663@nixpkgs.nixlore.dev>
In-Reply-To: <34580@nixpkgs.nixlore.dev>
References: <34580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34580#issuecomment-366424663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34580&attempt_id=e1db2f87-b670-40ff-abda-78a1fe944be0)

Partial log (click to expand)
```
********************************************************************************
Executing cythonize()
/build/h5py-2.7.1/h5py/h5p.pyx: cannot find cimported module 'mpi4py.mpi_c'
....................................s................x.........................s.........................................x....................................s....................................ss.....................................................ss...................ssssss.................................................................x....x........................x.....x.................................................ssss..............
----------------------------------------------------------------------
Ran 446 tests in 2.369s

OK (skipped=17, expected failures=6)
/nix/store/vha34zf871khdw7ppgbh1cqfmj9ffv5n-openmpi-3.0.0
/nix/store/s3vk26r78m9lcgdyixrnn6sax3bxs8xi-python3.6-h5py-2.7.1
```
