From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix monero-gui build
Date: Sun, 01 Apr 2018 09:27:42 +0000
Message-ID: <38218.c377774420@nixpkgs.nixlore.dev>
In-Reply-To: <38218@nixpkgs.nixlore.dev>
References: <38218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38218#issuecomment-377774420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38218&attempt_id=463ea2ea-0f36-415f-8cd3-2e82003f9e1f)

Attempted: monero, monero-gui

Partial log (click to expand)
```
installing
install flags: install SHELL=/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash
make: Nothing to be done for 'install'.
/nix/store/gv82dganjyq4mv42pxf0571g9b5azz31-stdenv-darwin/setup: line 106: /nix/store/g3s7g53vl44rlhim409fpami907wsbc2-qtwebengine-5.10.1/libexec/qt.conf: No such file or directory
builder for '/nix/store/msvsz3mpj297sb1mjz2xrqfxbnab9sk2-qtwebengine-5.10.1.drv' failed with exit code 1
[ 86%] Built target obj_wallet
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/kfh8znhdz79xka2h262128i5dmhwxwqq-monero-0.12.0.0.drv' failed with exit code 2
cannot build derivation '/nix/store/6264hd43qnkg8k3gb3rzgxhpkp5gaz24-monero-gui-2018-03-31.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6264hd43qnkg8k3gb3rzgxhpkp5gaz24-monero-gui-2018-03-31.drv', '/nix/store/kfh8znhdz79xka2h262128i5dmhwxwqq-monero-0.12.0.0.drv' failed
```
