From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyslurm: bump to unbreak (master)
Date: Tue, 09 Jan 2018 17:02:56 +0000
Message-ID: <33656.r87588327@nixpkgs.nixlore.dev>
In-Reply-To: <33656@nixpkgs.nixlore.dev>
References: <33656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33656#pullrequestreview-87588327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```

OK
gcc -pthread -shared -lgcc_s build/temp.linux-aarch64-2.7/pyslurm/pyslurm.o -L -L/slurm -L/nix/store/m7b50lpkgb5jgdxrzgqay9z5jc61mgvb-python-2.7.14/lib -Wl,-R/ -Wl,-R/slurm -lslurmdb -lslurm -lpython2.7 -o /build/source/pyslurm/pyslurm.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/apxvd33sl4xypg2fzgl0s4jjmqf7ivhd-python3.6-pyslurm-20171102
/nix/store/n5hvn64m3fg0dg5rqik0lfih76rlp70p-python2.7-pyslurm-20171102
```
