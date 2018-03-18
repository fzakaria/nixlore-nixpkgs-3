From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyslurm: 20171102 -> 20170302 to fix after slurm bump
Date: Sun, 18 Mar 2018 05:29:29 +0000
Message-ID: <37298.c373974144@nixpkgs.nixlore.dev>
In-Reply-To: <37298@nixpkgs.nixlore.dev>
References: <37298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37298#issuecomment-373974144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37298&attempt_id=8db93166-61f3-46f0-831d-f12a3cd106fc)

Attempted: python2Packages.pyslurm, python3Packages.pyslurm

The following builds were skipped because they don't evaluate on x86_64-linux: build

Partial log (click to expand)
```

OK
gcc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/pyslurm/pyslurm.o -L -L/slurm -L/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib -Wl,-R/ -Wl,-R/slurm -lslurmdb -lslurm -lpython2.7 -o /build/source/pyslurm/pyslurm.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/x2334ir07z989p2ax7cwyn61240035x1-python2.7-pyslurm-20170302
/nix/store/6s2n7rfa9mvv86i920d9jrs0z6hfc7ym-python3.6-pyslurm-20170302
```
