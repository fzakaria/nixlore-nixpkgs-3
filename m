From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: print failed test logs
Date: Sun, 18 Feb 2018 16:51:21 +0000
Message-ID: <35120.c366529345@nixpkgs.nixlore.dev>
In-Reply-To: <35120@nixpkgs.nixlore.dev>
References: <35120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35120#issuecomment-366529345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35120&attempt_id=8ab59f8c-93c0-4862-91ec-677320a26b3f)

Partial log (click to expand)
```
cannot build derivation '/nix/store/vd83129kxgm1ngjrqq4b1ay716krmjb8-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/201m2j1v1ddicsjrfaf04a3l4884n8ck-ncurses-6.0-20171125.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/v7dglabbp546p6plls1ambb3b9w2fpmj-openssl-1.0.2n.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6x4abdrr281isiw096y6mb3czz9ghy61-readline-6.3p08.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1zjrjvam4cpf3xyp3hf4dy2lhrccn8ql-python3-3.6.4.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/d5a35a9277fncpssrisz8b5vwicg4bbb-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/l3p1ih7kvals396fbp71mnp1mxsz50bx-python3.6-bootstrapped-pip-9.0.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hhlyn5fd7m742bm76famgzpjxwx397vp-python3.6-setuptools-38.4.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pmpdna1kw0r3ciyd67gkfcb8x1ds5vfp-meson-0.44.0.drv': 6 dependencies couldn't be built
error: build of '/nix/store/pmpdna1kw0r3ciyd67gkfcb8x1ds5vfp-meson-0.44.0.drv' failed
```
