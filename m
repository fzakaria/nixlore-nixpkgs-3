From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools: make gcc dependency explicit
Date: Sun, 18 Mar 2018 17:24:51 +0000
Message-ID: <37182.c374019284@nixpkgs.nixlore.dev>
In-Reply-To: <37182@nixpkgs.nixlore.dev>
References: <37182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37182#issuecomment-374019284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37182&attempt_id=13b053c2-dbcb-44f7-b2eb-88dda36f5686)

Attempted: samtools_0_1_19

Partial log (click to expand)
```
gcc -g -Wall -O2 -c -I.. -o bamcheck.o bamcheck.c
gcc -g -Wall -O2 -o bamcheck bamcheck.o -L.. -lm -lbam -lpthread -lz
make[1]: Leaving directory '/private/tmp/nix-build-samtools-0.1.19.drv-0/samtools-0.1.19/misc'
installing
post-installation fixup
gzipping man pages under /nix/store/6ghxhilhadl4xh1i5pc47vir5dyr7b3x-samtools-0.1.19/share/man/
strip is /nix/store/7yql2shjp9v78d5s6p264367np5zbl35-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ghxhilhadl4xh1i5pc47vir5dyr7b3x-samtools-0.1.19/bin
patching script interpreter paths in /nix/store/6ghxhilhadl4xh1i5pc47vir5dyr7b3x-samtools-0.1.19
/nix/store/6ghxhilhadl4xh1i5pc47vir5dyr7b3x-samtools-0.1.19
```
