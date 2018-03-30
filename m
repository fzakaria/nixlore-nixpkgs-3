From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 4.5 -> 4.5.2
Date: Fri, 30 Mar 2018 06:03:42 +0000
Message-ID: <37219.c377453446@nixpkgs.nixlore.dev>
In-Reply-To: <37219@nixpkgs.nixlore.dev>
References: <37219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37219#issuecomment-377453446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37219&attempt_id=59a1392f-05b3-4825-8920-d3102eb43b5a)

Attempted: mercurial

Partial log (click to expand)
```
cannot build derivation '/nix/store/d70fw2vvdrlhf9q2yv7va4y02v4l8dz4-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/b0zcv4z95l9rmdx7wpwnj07850g16g3y-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9j0zfkk9fysnzcsgfndcfdmrdggplivg-python2.7-mock-2.0.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/q6ni4311wis7pgpp0rwl4igijijd5wiq-python2.7-pytest-3.4.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/x3q1bz2h6knr67r12lkhdgldb8d54mf0-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/kbhmlvmd4cp7fsp8j8aing6js3zds7y2-python2.7-geventhttpclient-1.3.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/ls690vhl82a6vmnbmfajj7863gwn0q9v-python2.7-dulwich-0.18.6.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/nj1vahkyyhn8mh630ghmmk3gy0cblki9-python2.7-hg-git-0.8.11.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/j8g4gsgcqg4frih3wj3nnkggr4y2ysja-mercurial-4.5.2.drv': 12 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/j8g4gsgcqg4frih3wj3nnkggr4y2ysja-mercurial-4.5.2.drv' failed
```
