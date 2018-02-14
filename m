From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menu-cache: 1.0.2 -> 1.1.0
Date: Wed, 14 Feb 2018 09:05:02 +0000
Message-ID: <34895.c365539491@nixpkgs.nixlore.dev>
In-Reply-To: <34895@nixpkgs.nixlore.dev>
References: <34895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34895#issuecomment-365539491
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bad hash causing build failure.

I do not understand the bad hash. On my system it is ok:
```
$ nix-prefetch-url -A menu-cache.src
downloading ‘http://downloads.sourceforge.net/lxde/menu-cache-1.1.0.tar.xz’... [0/0 KiB, 0.0 KiB/s]
path is ‘/nix/store/q929h3v6p8s80n2v7cxm0lrd268n5cc5-menu-cache-1.1.0.tar.xz’
1iry4zlpppww8qai2cw4zid4081hh7fz8nzsp5lqyffbkm2yn0pd

$ nix-prefetch-url -A jgmenu.src
downloading ‘https://github.com/johanmalm/jgmenu/archive/v0.8.1.tar.gz’... [0/0 KiB, 0.0 KiB/s]
unpacking...
path is ‘/nix/store/nk9p1a4v1h7qlp9v6mpfpgk00d4qpjkz-source’
1f9fy95ivxdqqisvh81d8c5clxf17g0b2bnzxyhz176gvi4cjc3r
```
