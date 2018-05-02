From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-18.03] slurm: 17.11.3 -> 17.11.5 (Fix CVE-2018-7033)
Date: Wed, 02 May 2018 18:43:33 +0000
Message-ID: <39688.c386080168@nixpkgs.nixlore.dev>
In-Reply-To: <39688@nixpkgs.nixlore.dev>
References: <39688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39688#issuecomment-386080168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39688&attempt_id=7bfde9c1-ab16-46d8-99b4-ad32b531c756)

Attempted: python36Packages.pyslurm, python27Packages.pyslurm

Partial log (click to expand)
```

OK
gcc -pthread -shared -lgcc_s build/temp.linux-aarch64-2.7/pyslurm/pyslurm.o -L -L/slurm -L/nix/store/pqby5j0dwxz3bzh0gpqlfrjvvb614r2b-python-2.7.14/lib -Wl,-R/ -Wl,-R/slurm -lslurmdb -lslurm -lpython2.7 -o /build/source/pyslurm/pyslurm.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/ji3i65aynv3qb287aalq4z0ms9v9ivj0-python3.6-pyslurm-20180427
/nix/store/fzcs710cbfiyrb3ylgfh03kp3dp19wms-python2.7-pyslurm-20180427
```
