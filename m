From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: add lz4 dependency
Date: Fri, 05 Oct 2018 17:06:51 +0000
Message-ID: <47922.c427434489@nixpkgs.nixlore.dev>
In-Reply-To: <47922@nixpkgs.nixlore.dev>
References: <47922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47922#issuecomment-427434489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47922&attempt_id=06ffe5f1-aba0-42d1-90dd-30c7e17e5a06)

Attempted: slurm

Partial log (click to expand)
```
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:578: sbcast] Error 1
make[3]: Leaving directory '/build/source/src/sbcast'
make[2]: *** [Makefile:563: all-recursive] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:690: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:589: all] Error 2
builder for '/nix/store/z290ga5l27n11kyqk2z90pf6lbmagcd5-slurm-18.08.0-1.drv' failed with exit code 2
error: build of '/nix/store/z290ga5l27n11kyqk2z90pf6lbmagcd5-slurm-18.08.0-1.drv' failed
```
