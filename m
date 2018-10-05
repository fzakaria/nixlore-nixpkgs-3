From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: add lz4 dependency
Date: Fri, 05 Oct 2018 17:06:30 +0000
Message-ID: <47922.c427434384@nixpkgs.nixlore.dev>
In-Reply-To: <47922@nixpkgs.nixlore.dev>
References: <47922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47922#issuecomment-427434384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47922&attempt_id=9dcdce2d-9f4a-42a7-b303-d1847a8d4827)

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
builder for '/nix/store/c4sdajh1sszivganr7dp00w2jdbqz2y6-slurm-18.08.0-1.drv' failed with exit code 2
error: build of '/nix/store/c4sdajh1sszivganr7dp00w2jdbqz2y6-slurm-18.08.0-1.drv' failed
```
