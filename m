From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] monero-gui: 2018-03-31 -> 0.12.0.0
Date: Wed, 04 Apr 2018 11:11:47 +0000
Message-ID: <38408.c378564328@nixpkgs.nixlore.dev>
In-Reply-To: <38408@nixpkgs.nixlore.dev>
References: <38408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38408#issuecomment-378564328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38408&attempt_id=6e7bf74b-5e1b-4801-960b-55b087215575)

Attempted: monero, monero-gui

Partial log (click to expand)
```
running tests
check flags: -j8 -l8 SHELL=/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash VERBOSE=y check
make: Nothing to be done for 'check'.
installing
install flags: install SHELL=/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash
make: Nothing to be done for 'install'.
/nix/store/gv82dganjyq4mv42pxf0571g9b5azz31-stdenv-darwin/setup: line 106: /nix/store/g3s7g53vl44rlhim409fpami907wsbc2-qtwebengine-5.10.1/libexec/qt.conf: No such file or directory
builder for '/nix/store/msvsz3mpj297sb1mjz2xrqfxbnab9sk2-qtwebengine-5.10.1.drv' failed with exit code 1
cannot build derivation '/nix/store/6s0iya1wac8r44hqc5ixvkvpi2j8viwa-monero-gui-0.12.0.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6s0iya1wac8r44hqc5ixvkvpi2j8viwa-monero-gui-0.12.0.0.drv', '/nix/store/wny8hbgrpr64pm463p0yc3rn7ak90l79-monero-0.12.0.0.drv' failed
```
