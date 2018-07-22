From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Sun, 22 Jul 2018 14:58:26 +0000
Message-ID: <43969.c406872750@nixpkgs.nixlore.dev>
In-Reply-To: <43969@nixpkgs.nixlore.dev>
References: <43969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43969#issuecomment-406872750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43969&attempt_id=527de0bf-4ba0-4ab8-9997-c2e3d117a962)

Attempted: pipenv, python

Partial log (click to expand)
```
cannot build derivation '/nix/store/l0ambbbbgdklw9ijy5bf7gyjxwxjgxsm-python3.6-pytest-xdist-1.22.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/056rrmjh3mj87zng12rkj5lp19ffz886-python3.6-hypothesis-3.66.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dwfwvl50f0am8m2blbn5mc5ak0ixq98p-python3.6-chardet-3.0.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/v99j5fav4sdi8z5lqjzl65lqgiyxd5n6-python3.6-cryptography-2.3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5p8x9zrhd0y1hr67p2a9a94d00ybdrjz-python3.6-parver-0.1.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zp2kax9dj7q8jj6zfb92qjx0idk7706c-python3.6-pyOpenSSL-18.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/frqc51pa37adj5a4z3l2h2akjn10qd0p-python3.6-urllib3-1.23.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l9bh35160cwn79npf002w42w7gmfcvck-python3.6-requests-2.19.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3pw1d49dgmwr6qnv8y8dghmdprb9cxbm-pipenv-2018.7.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/3pw1d49dgmwr6qnv8y8dghmdprb9cxbm-pipenv-2018.7.1.drv' failed
```
