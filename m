From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysam: init at 0.13
Date: Fri, 02 Feb 2018 21:28:42 +0000
Message-ID: <34532.c362712954@nixpkgs.nixlore.dev>
In-Reply-To: <34532@nixpkgs.nixlore.dev>
References: <34532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34532#issuecomment-362712954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34532&attempt_id=429756ae-93b3-457a-bff0-e8dd5ae6b1a1)

Partial log (click to expand)
```
shrinking /nix/store/mbf876p0wyrqvz02q92jdnkvcq4ajap0-python3.6-pysam-0.13/lib/python3.6/site-packages/pysam/libcutils.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/mbf876p0wyrqvz02q92jdnkvcq4ajap0-python3.6-pysam-0.13/lib/python3.6/site-packages/pysam/libcvcf.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mbf876p0wyrqvz02q92jdnkvcq4ajap0-python3.6-pysam-0.13/lib 
patching script interpreter paths in /nix/store/mbf876p0wyrqvz02q92jdnkvcq4ajap0-python3.6-pysam-0.13
checking for references to /tmp/nix-build-python3.6-pysam-0.13.drv-0 in /nix/store/mbf876p0wyrqvz02q92jdnkvcq4ajap0-python3.6-pysam-0.13...
running install tests
/nix/store/4zaswd1lyncz1jmjkfd3hjz33vakpwx7-stdenv/setup: line 1222: py.test: command not found
builder for ‘/nix/store/yhcz6xw95m6pban19a3lvm4qvz2g7kzj-python3.6-pysam-0.13.drv’ failed with exit code 127
error: build of ‘/nix/store/3xv20aymh719hkhkvw2an0hg45gpbm9b-python2.7-pysam-0.13.drv’, ‘/nix/store/yhcz6xw95m6pban19a3lvm4qvz2g7kzj-python3.6-pysam-0.13.drv’ failed
```
