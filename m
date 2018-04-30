From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyslurm: 20170302 -> 20180427
Date: Mon, 30 Apr 2018 01:53:57 +0000
Message-ID: <39694.c385300406@nixpkgs.nixlore.dev>
In-Reply-To: <39694@nixpkgs.nixlore.dev>
References: <39694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39694#issuecomment-385300406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39694&attempt_id=e10f364e-7c6a-48cb-85ab-dc8ed0e5f9ef)

Attempted: python2Packages.pyslurm, python3Packages.pyslurm

Partial log (click to expand)
```

OK
gcc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/pyslurm/pyslurm.o -L -L/slurm -L/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/lib -Wl,-R/ -Wl,-R/slurm -lslurmdb -lslurm -lpython2.7 -o /build/source/pyslurm/pyslurm.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/xp3mi1pxni065gzzj0wvwzfnz9a0rykl-python2.7-pyslurm-20180427
/nix/store/k6rzjnccskm8xi5v2khdh90lpkvgk7qq-python3.6-pyslurm-20180427
```
