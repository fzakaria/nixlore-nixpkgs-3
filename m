From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.7.0 -> 2.8.0
Date: Tue, 27 Feb 2018 11:23:51 +0000
Message-ID: <35731.c368842718@nixpkgs.nixlore.dev>
In-Reply-To: <35731@nixpkgs.nixlore.dev>
References: <35731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35731#issuecomment-368842718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35731&attempt_id=5a913d5e-1273-488b-a6d3-cdd4bc49bc68)

Partial log (click to expand)
```
cannot build derivation '/nix/store/2pi14djsc4rfz60x533d0kxkrgv1xd1p-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/i7z2dg2xnlabpyqg1c5whyqm14w1m96f-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/czjl2v74q6n60lw75ffx4mvqdgsxsl5a-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/ra4z07df1d1cz6d86p7s2j1n88dszzhv-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/1nv750mgldhfjhqp0fdbal76y9ln71qc-hook.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/k6q8dwsi7wkdcxnlqgvzgfx770a5gzk2-python2.7-bootstrapped-pip-9.0.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/y0rwk07jhvy1m19qnrnxfb7yg504ijxj-python2.7-setuptools-38.4.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9xamq0zgk0lkxp9if4nmb3hyil0n567m-python2.7-gyp-2015-06-11.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/k3npg17jh7x7m4zgg08mdv0jqw70raa1-http-parser-2.8.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/k3npg17jh7x7m4zgg08mdv0jqw70raa1-http-parser-2.8.0.drv' failed
```
