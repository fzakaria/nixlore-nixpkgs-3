From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyslurm: bump to unbreak
Date: Tue, 09 Jan 2018 16:54:08 +0000
Message-ID: <33640.r87585399@nixpkgs.nixlore.dev>
In-Reply-To: <33640@nixpkgs.nixlore.dev>
References: <33640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33640#pullrequestreview-87585399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
gcc -pthread -shared build/temp.linux-x86_64-3.6/pyslurm/pyslurm.o -L -L/slurm -L/nix/store/cwxxbpfz2i2j34f3sgmd6vdl6wv98c2s-python3-3.6.4/lib -Wl,--enable-new-dtags,-R/ -Wl,--enable-new-dtags,-R/slurm -lslurmdb -lslurm -lpython3.6m -o /tmp/nix-build-python3.6-pyslurm-20171102.drv-0/pyslurm-a2acbc820da419e308c5817998d2abe78a7b75e6-src/pyslurm/pyslurm.cpython-36m-x86_64-linux-gnu.so
/nix/store/2bsghmis6hrkykcwpkarbk6g4vs7gfck-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/dist.py:351: UserWarning: Normalizing '17.02.0' to '17.2.0'
  normalized_version,

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/z7vvv0524r9zr37d25s2chhnwl7yi67a-python3.6-pyslurm-20171102
/nix/store/418jy3gcafhfx4ms656dbgj36yr43zzj-python2.7-pyslurm-20171102
```
