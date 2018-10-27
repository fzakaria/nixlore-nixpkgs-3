From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix attrname, add sagemath alias (18.09)
Date: Sat, 27 Oct 2018 12:47:09 +0000
Message-ID: <49249.c433617453@nixpkgs.nixlore.dev>
In-Reply-To: <49249@nixpkgs.nixlore.dev>
References: <49249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49249#issuecomment-433617453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49249&attempt_id=cf43b2b8-3894-4a94-8c18-b80ac024427c)

Attempted: sage

Partial log (click to expand)
```
collision between `/nix/store/hmwpgjpdpgli5243biliqnqf657sfcy7-python2.7-backports.shutil_get_terminal_size-unstable-2016-02-21/lib/python2.7/site-packages/backports/__init__.pyc' and `/nix/store/cn0dgc09hr9dka55mxkm5mzc92jh95ml-python2.7-backports.functools_lru_cache-1.5/lib/python2.7/site-packages/backports/__init__.pyc'
collision between `/nix/store/hmwpgjpdpgli5243biliqnqf657sfcy7-python2.7-backports.shutil_get_terminal_size-unstable-2016-02-21/lib/python2.7/site-packages/backports/__init__.py' and `/nix/store/cn0dgc09hr9dka55mxkm5mzc92jh95ml-python2.7-backports.functools_lru_cache-1.5/lib/python2.7/site-packages/backports/__init__.py'
collision between `/nix/store/xcfj6qzlklpqfw6xg9v52ymx2x8vck8d-python2.7-configparser-3.5.0/lib/python2.7/site-packages/backports/__init__.pyc' and `/nix/store/cn0dgc09hr9dka55mxkm5mzc92jh95ml-python2.7-backports.functools_lru_cache-1.5/lib/python2.7/site-packages/backports/__init__.pyc'
collision between `/nix/store/xcfj6qzlklpqfw6xg9v52ymx2x8vck8d-python2.7-configparser-3.5.0/lib/python2.7/site-packages/backports/__init__.py' and `/nix/store/cn0dgc09hr9dka55mxkm5mzc92jh95ml-python2.7-backports.functools_lru_cache-1.5/lib/python2.7/site-packages/backports/__init__.py'
created 1266 symlinks in user environment
cannot build derivation '/nix/store/qn6ba5d0x1cadnjxirbzn4ksh0ij5xg0-sage-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yx4xa76kaigpg9xmnzry20b3ii3a48fx-sage-with-env-8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xbbvnnbrrx7vc0zqgaiasclncwg0b9ii-sage-tests-8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/12h7bk9kz7c46a7ganfaqij0hywbipbz-sage-8.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/12h7bk9kz7c46a7ganfaqij0hywbipbz-sage-8.3.drv' failed
```
