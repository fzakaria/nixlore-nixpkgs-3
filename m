From: "fxfactorial" <fxfactorial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-4.3: Patch 42 changed its hash
Date: Wed, 09 Dec 2015 17:18:14 +0000
Message-ID: <11512.c163329510@nixpkgs.nixlore.dev>
In-Reply-To: <11512@nixpkgs.nixlore.dev>
References: <11512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11512#issuecomment-163329510
X-GitHub-Login: fxfactorial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Okay, so did a git pull in the nixpkgs repo with same result and same after `nix-channel --update`

``` shell
trying http://ftpmirror.gnu.org/bash/bash-4.3-patches/bash43-042
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   326  100   326    0     0    367      0 --:--:-- --:--:-- --:--:--  1621
100  1535  100  1535    0     0   1263      0  0:00:01  0:00:01 --:--:-- 17247
output path ‘/nix/store/pdwz581jbf27cm2lvmngrhnrbyd5bv7a-bash43-042’ should have sha256 hash ‘1bwhssay66n75fy0pxcrwbm032s6fvfg7dblzbrzzn5k38a56nmp’, instead has ‘06a90k0p6bqc4wk2dsmapna69124an76xvlnlj3xm497vci968dc’
cannot build derivation ‘/nix/store/mcz594fvkwrf2ighnz2xh9w1qgznj5cy-bash-4.3-p42.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/n69kz335c800n2b6izsjbw60rlnvp87c-binutils-2.23.1.tar.bz2’
killing process 22230
cannot build derivation ‘/nix/store/bpz19s2byr1vh11gvvrvhk35fpw83qxi-libbrotli.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/bpz19s2byr1vh11gvvrvhk35fpw83qxi-libbrotli.drv’ failed
```

and fwiw

``` shell
 nix-channel --version
nix-channel (Nix) 1.10
```
