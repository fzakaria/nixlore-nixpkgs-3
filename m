From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyslurm: bump to unbreak (master)
Date: Tue, 09 Jan 2018 17:02:01 +0000
Message-ID: <33656.r87588048@nixpkgs.nixlore.dev>
In-Reply-To: <33656@nixpkgs.nixlore.dev>
References: <33656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33656#pullrequestreview-87588048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
gcc -pthread -shared build/temp.linux-x86_64-3.6/pyslurm/pyslurm.o -L -L/slurm -L/nix/store/4wqa1whb42khic67rv9jgip30nxmaii8-python3-3.6.4/lib -Wl,--enable-new-dtags,-R/ -Wl,--enable-new-dtags,-R/slurm -lslurmdb -lslurm -lpython3.6m -o /tmp/nix-build-python3.6-pyslurm-20171102.drv-0/source/pyslurm/pyslurm.cpython-36m-x86_64-linux-gnu.so
/nix/store/a7g1z3cbip7gsd8qwnd3w8qmng9jh43x-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/dist.py:349: UserWarning: Normalizing '17.02.0' to '17.2.0'
  normalized_version,

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/nma4m8d1i127hqlkb9fp17fy20ds8jcs-python3.6-pyslurm-20171102
/nix/store/ixnl04qipfgkb1nmpniaapffyabmp8h2-python2.7-pyslurm-20171102
```
