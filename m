From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Wed, 21 Mar 2018 23:42:51 +0000
Message-ID: <37316.c375131593@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-375131593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=2c5f6c6f-71d5-45a7-b65b-a539274d9a57)

Attempted: qutebrowser

Partial log (click to expand)
```
check flags: -j4 -l4 SHELL=/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash VERBOSE=y check
make: Nothing to be done for 'check'.
installing
install flags: install SHELL=/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash
make: Nothing to be done for 'install'.
/nix/store/w3k60lgxbkj1sj1zpyh50671qpky0v1w-stdenv-darwin/setup: line 106: /nix/store/44yykbanxjh3763w3zlh6hikzclvw4cj-qtwebengine-5.10.1/libexec/qt.conf: No such file or directory
builder for '/nix/store/75vsp0xwjhmkq9hmv0v86hdi7zx7qqc9-qtwebengine-5.10.1.drv' failed with exit code 1
cannot build derivation '/nix/store/li6s74fqn3nfnfgkln3zrc26h0fs3bn5-python3.6-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8a26pfm9xv6xqdgjnvl21772i5yv5f4q-qutebrowser-1.2.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/8a26pfm9xv6xqdgjnvl21772i5yv5f4q-qutebrowser-1.2.0.drv' failed
```
