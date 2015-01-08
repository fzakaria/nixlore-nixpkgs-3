From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add freefall: hard drive protection on HP/Dell laptops
Date: Thu, 08 Jan 2015 13:46:23 +0000
Message-ID: <5615.c69180541@nixpkgs.nixlore.dev>
In-Reply-To: <5615@nixpkgs.nixlore.dev>
References: <5615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5615#issuecomment-69180541
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to build `linuxPackages.freefall`, not sure if it's a problem of mine:

```
building path(s) `/nix/store/xy4i03aadj9nbax7lnizr78v6kidjg03-freefall-3.14.27'
building /nix/store/xy4i03aadj9nbax7lnizr78v6kidjg03-freefall-3.14.27
unpacking sources
unpacking source archive /nix/store/mgqpnnvmbrzva4pdbadlyai4phrajhg4-linux-3.14.27.tar.xz
source root is linux-3.14.27
patching sources
configuring
no configure script, doing nothing
building
cat: Documentation/laptops/freefall.c: No such file or directory
/nix/store/nrxyygy0wqski1klq0305d3h523k41ps-glibc-2.20/lib/crt1.o: In function `_start':
(.text+0x20): undefined reference to `main'
collect2: error: ld returned 1 exit status
builder for `/nix/store/8synixmrk1d2ks1q93s6d97kppf3chyk-freefall-3.14.27.drv' failed with exit code 1
error: build of `/nix/store/8synixmrk1d2ks1q93s6d97kppf3chyk-freefall-3.14.27.drv' failed
```
