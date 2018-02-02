From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysam: init at 0.13
Date: Fri, 02 Feb 2018 21:36:20 +0000
Message-ID: <34532.c362714778@nixpkgs.nixlore.dev>
In-Reply-To: <34532@nixpkgs.nixlore.dev>
References: <34532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34532#issuecomment-362714778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34532&attempt_id=none)

Partial log (click to expand)
```
shrinking /nix/store/a8k2zbm86lmx5cz2mi29mwsr3bm17ymd-python3.6-pysam-0.13/lib/python3.6/site-packages/pysam/libcutils.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/a8k2zbm86lmx5cz2mi29mwsr3bm17ymd-python3.6-pysam-0.13/lib/python3.6/site-packages/pysam/libcvcf.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a8k2zbm86lmx5cz2mi29mwsr3bm17ymd-python3.6-pysam-0.13/lib
patching script interpreter paths in /nix/store/a8k2zbm86lmx5cz2mi29mwsr3bm17ymd-python3.6-pysam-0.13
checking for references to /build in /nix/store/a8k2zbm86lmx5cz2mi29mwsr3bm17ymd-python3.6-pysam-0.13...
running install tests
/nix/store/aci5ir60cxnl692vx652y4sawm592igr-stdenv/setup: line 1222: py.test: command not found
builder for '/nix/store/0q8qlbn11bk7vjpvka1022yyi230y957-python3.6-pysam-0.13.drv' failed with exit code 127
error: build of '/nix/store/0q8qlbn11bk7vjpvka1022yyi230y957-python3.6-pysam-0.13.drv', '/nix/store/0z51frnycwz59wjvkid454vgcrbdsk08-python2.7-pysam-0.13.drv' failed
```
