From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] cc-wrapper use xargs
Date: Mon, 23 Apr 2018 03:53:49 +0000
Message-ID: <39353.c383447158@nixpkgs.nixlore.dev>
In-Reply-To: <39353@nixpkgs.nixlore.dev>
References: <39353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39353#issuecomment-383447158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39353&attempt_id=e7e0c146-3b08-4e71-bd43-656289a64eba)

Attempted: arb, diskrsync, eclib, enhanced-ctorrent, zfs

The following builds were skipped because they don't evaluate on x86_64-linux: mono

Partial log (click to expand)
```
cannot build derivation '/nix/store/9a47c7cv7nbr6mamgsasj1x5m2h94599-python2.7-hg-git-0.8.11.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vfmw41cfwih6yx4b5bsa94xdp7j7xpsa-mercurial-4.5.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/qsq6zyircrnd5a3991qjvi133k5f2v15-texlive-core-big.bin-2017.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/dkcfc33zyc7xjp5pa0q10zqc18d6ymdv-go-1.10.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/dpnp9svfjgh0d4b2g4pq7y2n2s7n8hj3-texlive-combined-basic-2017.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/yi7a44mr30915lw6y2757bsjircjh7zs-govers-20150109-3b5f175.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jcv9jhl45xinkyxshshwkf5463nqkd7q-pari-2.9.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/g53dc8cwxpl5v8vw9bp5bjbcq96myzsd-diskrsync-unstable-2018-02-03.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/mbxx81ckah76sa1savgzpdnv3w4l0cjp-eclib-20171002.drv': 6 dependencies couldn't be built
error: build of '/nix/store/g53dc8cwxpl5v8vw9bp5bjbcq96myzsd-diskrsync-unstable-2018-02-03.drv', '/nix/store/g85zs6mcyzmwwvd3v4gl123s6v0kyb2a-enhanced-ctorrent.drv', '/nix/store/mbxx81ckah76sa1savgzpdnv3w4l0cjp-eclib-20171002.drv', '/nix/store/w2h6vns4jrrh9alg8wa31046mfmvkr0c-zfs-user-0.7.8.drv', '/nix/store/z13r4y1q7chxvhgzfva73bpgyhznrryi-arb-2.13.0.drv' failed
```
