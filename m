From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 8.0 -> 8.1, fix sandbox build
Date: Fri, 26 Jan 2018 16:44:44 +0000
Message-ID: <34291.r91897020@nixpkgs.nixlore.dev>
In-Reply-To: <34291@nixpkgs.nixlore.dev>
References: <34291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34291#pullrequestreview-91897020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
[openblas-0.2.20.p1] Warning: 'scale2' may be used uninitialized in this function [-Wmaybe-uninitialized]
[openblas-0.2.20.p1] gfortran -O2 -Wall -m64 -fPIC -c -o stpcon.o stpcon.f
[openblas-0.2.20.p1] gfortran -O2 -Wall -m64 -fPIC -c -o stprfs.o stprfs.f
[openblas-0.2.20.p1] gfortran -O2 -Wall -m64 -fPIC -c -o stptri.o stptri.f
[openblas-0.2.20.p1] stptri.f:229:0:
[openblas-0.2.20.p1] 
[openblas-0.2.20.p1]       $                     AP( JCLAST ), AP( JC+1 ), 1 )
[openblas-0.2.20.p1]  
building of ‘/nix/store/my9pnv0yd9wdblk0lzjk0w49rik53jax-sage-8.1.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/my9pnv0yd9wdblk0lzjk0w49rik53jax-sage-8.1.drv’ failed
```
