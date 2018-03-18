From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyslurm: 20171102 -> 20170302 to fix after slurm bump
Date: Sun, 18 Mar 2018 05:33:00 +0000
Message-ID: <37298.c373974246@nixpkgs.nixlore.dev>
In-Reply-To: <37298@nixpkgs.nixlore.dev>
References: <37298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37298#issuecomment-373974246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37298&attempt_id=9b8afb97-9d47-4c6b-aa93-d3b1cc7b705a)

Attempted: python2Packages.pyslurm, python3Packages.pyslurm

The following builds were skipped because they don't evaluate on aarch64-linux: build

Partial log (click to expand)
```

OK
gcc -pthread -shared -lgcc_s build/temp.linux-aarch64-2.7/pyslurm/pyslurm.o -L -L/slurm -L/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/lib -Wl,-R/ -Wl,-R/slurm -lslurmdb -lslurm -lpython2.7 -o /build/source/pyslurm/pyslurm.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/src2d0fk7gpf6wq9ayaffxm869sm4gih-python2.7-pyslurm-20170302
/nix/store/ny0fmf6ij7z39w0xlclcwvv9pkib1b10-python3.6-pyslurm-20170302
```
