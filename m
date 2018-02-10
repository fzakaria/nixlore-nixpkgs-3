From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: 1.10.7->3.0.0, add markuskowa as maintainer
Date: Sat, 10 Feb 2018 10:23:06 +0000
Message-ID: <34065.c364641493@nixpkgs.nixlore.dev>
In-Reply-To: <34065@nixpkgs.nixlore.dev>
References: <34065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34065#issuecomment-364641493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34065&attempt_id=19500ddb-10dd-426c-bcdb-2f3c45d9969f)

Partial log (click to expand)
```

********************************************************************************
Executing cythonize()
/private/tmp/nix-build-python3.6-h5py-2.7.1.drv-0/h5py-2.7.1/h5py/h5p.pyx: cannot find cimported module 'mpi4py.mpi_c'
.....................................................x.........................s.........................................x....................................s................................................................................................................ssssss.................................................................x....x........................x.....x.................................................ssss..............
----------------------------------------------------------------------
Ran 446 tests in 0.634s

OK (skipped=12, expected failures=6)
/nix/store/p8k48wwlrkqa96wspwi66sfs3yddw6g8-python3.6-h5py-2.7.1
```
