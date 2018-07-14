From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: enable optimizations
Date: Sat, 14 Jul 2018 14:50:41 +0000
Message-ID: <43442.c405028220@nixpkgs.nixlore.dev>
In-Reply-To: <43442@nixpkgs.nixlore.dev>
References: <43442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43442#issuecomment-405028220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43442&attempt_id=cbc1cf81-63b1-4e3a-bdb4-1b64597b7131)

Attempted: python

Partial log (click to expand)
```
cannot build derivation '/nix/store/s2amfy3krl19l5xs2jlbvcmkzk371y37-python-2.7.15.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/0706xvwvs6fi4l4r19vg70b3in3z56fw-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ab0gb1d08pkppvlylvmpgc6nv1wsawbh-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/pnh5qavvgzla65kj3yspg9an315sjm49-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/y9bl1l8s94s3jsa0ncz8d53gf6dkq3hr-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/64n4zsr0yrzlx64qg0gkajsji55n9j1b-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/jidrjk5j8k0m1y4114arvkbwvf5x56gp-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xypq024ba02npfdzxbhg4m6fj4bbnxm9-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/l54w00xqk3m0hvb2blkwi8hzyzxbxi08-python-2.7.15.drv': 15 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/l54w00xqk3m0hvb2blkwi8hzyzxbxi08-python-2.7.15.drv' failed
```
