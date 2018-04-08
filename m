From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.16.1
Date: Sun, 08 Apr 2018 06:41:05 +0000
Message-ID: <38592.c379525132@nixpkgs.nixlore.dev>
In-Reply-To: <38592@nixpkgs.nixlore.dev>
References: <38592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38592#issuecomment-379525132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38592&attempt_id=902445ba-a3cd-4747-b1fc-c80fbb421823)

Attempted: automake

Partial log (click to expand)
```
cannot build derivation '/nix/store/9dnr26g0g9l0q3v79052y8vw4sd57fgz-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/a2ndm9qih6lw0xdwbnbk61axx3hchmlr-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/j4qq9402lnb3sc73v4liryzzjmr943gx-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/28735a58a42zshk0yc70vq4m8zvpyl0i-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/pcp3hnz6vp3v8jmm8bpn271ybsdshs9g-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/ydp575yw2w0j7i4s1gh5152x4xxyp4z3-gnum4-1.4.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dxhgwfmw8zdk7mqw57fagfp1jj1gvwlh-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ym0ipbpixhajhl6lxxgdzlnwdcsr0dkq-autoconf-2.69.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0y99x8j5pkf58b8r4c1n28r82611npar-automake-1.16.1.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0y99x8j5pkf58b8r4c1n28r82611npar-automake-1.16.1.drv' failed
```
