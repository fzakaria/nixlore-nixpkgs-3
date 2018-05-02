From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-18.03] slurm: 17.11.3 -> 17.11.5 (Fix CVE-2018-7033)
Date: Wed, 02 May 2018 18:37:32 +0000
Message-ID: <39688.c386078342@nixpkgs.nixlore.dev>
In-Reply-To: <39688@nixpkgs.nixlore.dev>
References: <39688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39688#issuecomment-386078342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39688&attempt_id=0a93217a-dff4-4cfe-9349-4e457cbd7327)

Attempted: python36Packages.pyslurm, python27Packages.pyslurm

Partial log (click to expand)
```

OK
gcc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/pyslurm/pyslurm.o -L -L/slurm -L/nix/store/nx3jw576gqw01iiijgsav39w2qa4cni2-python-2.7.14/lib -Wl,-R/ -Wl,-R/slurm -lslurmdb -lslurm -lpython2.7 -o /build/source/pyslurm/pyslurm.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/cx9zc94dpi3wq54b2wjjr3c2s6ayc1cc-python3.6-pyslurm-20180427
/nix/store/zql1gzipdcasvlw3yd6920s0i3yfhzsn-python2.7-pyslurm-20180427
```
