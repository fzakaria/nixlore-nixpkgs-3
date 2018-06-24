From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.5 -> 17.11.7, pyslurm: 20180427 -> 20180604
Date: Sun, 24 Jun 2018 20:57:15 +0000
Message-ID: <42536.c399787083@nixpkgs.nixlore.dev>
In-Reply-To: <42536@nixpkgs.nixlore.dev>
References: <42536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42536#issuecomment-399787083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42536&attempt_id=5fa62932-1f6f-4333-91c4-867b3ff8ae4c)

Attempted: slurm, pythonPackages.pyslurm

Partial log (click to expand)
```
   slurmdb_tres_rec_t __pyx_v_acct_tres_rec;
                      ^~~~~~~~~~~~~~~~~~~~~
gcc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/pyslurm/pyslurm.o -L -L/slurm -L/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/lib -Wl,-R/ -Wl,-R/slurm -lslurmdb -lslurm -lpython2.7 -o /build/source/pyslurm/pyslurm.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/mh9pkscw7lpxhw0wxjj8ncxln11grra3-slurm-17.11.7
/nix/store/3nhzkx90vyi2jvc5v3anag04p8vlg44b-python2.7-pyslurm-20180604
```
