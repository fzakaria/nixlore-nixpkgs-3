From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysam: init at 0.13
Date: Mon, 05 Feb 2018 23:40:59 +0000
Message-ID: <34532.c363259295@nixpkgs.nixlore.dev>
In-Reply-To: <34532@nixpkgs.nixlore.dev>
References: <34532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34532#issuecomment-363259295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34532&attempt_id=a2bcf790-ffd0-4500-b2eb-72bd20d363e1)

Partial log (click to expand)
```
Usage: test-regidx [OPTIONS]
Options:
   -h, --help          this help message
   -s, --seed <int>    random seed
   -v, --verbose       increase verbosity by giving multiple times
make: *** [Makefile:247: test-plugins] Error 1
builder for '/nix/store/2k4xwjhxa1650x0x5gs8pf4ixhkkqzpx-bcftools-1.6.drv' failed with exit code 2
cannot build derivation '/nix/store/xdkizrhkgxqjjawd8agwnq8wy38yjm0d-python2.7-pysam-0.13.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7ig76c3587bhs2sx9y6qdvkzp27d1spk-python3.6-pysam-0.13.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7ig76c3587bhs2sx9y6qdvkzp27d1spk-python3.6-pysam-0.13.0.drv', '/nix/store/xdkizrhkgxqjjawd8agwnq8wy38yjm0d-python2.7-pysam-0.13.0.drv' failed
```
