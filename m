From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: Always create proper so file, support blas
Date: Mon, 09 Apr 2018 07:19:24 +0000
Message-ID: <38120.c379658150@nixpkgs.nixlore.dev>
In-Reply-To: <38120@nixpkgs.nixlore.dev>
References: <38120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38120#issuecomment-379658150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38120&attempt_id=b1e38669-dafe-4437-b219-3042fb276653)

Attempted: arb

Partial log (click to expand)
```
    CC   ../build/padic/test/t-mul
    CC   ../build/padic/test/t-sub
    CC   ../build/padic/test/t-exp
    CC   ../build/padic/test/t-randtest
    CC   ../build/padic/test/t-shift
    CC   ../build/padic/test/t-get_set_fmpz
    CC   ../build/padic/test/t-log
building of '/nix/store/sc081ivnb43fc94yyvllabkckbip1x8c-flint-2.5.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/lnpk5jbjqfpkiwhlszr88is830n5mh62-arb-2.8.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lnpk5jbjqfpkiwhlszr88is830n5mh62-arb-2.8.1.drv' failed
```
