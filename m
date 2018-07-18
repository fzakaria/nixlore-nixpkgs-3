From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-xfce-icon-theme: 0.11 -> 0.12
Date: Wed, 18 Jul 2018 22:33:17 +0000
Message-ID: <43773.c406095002@nixpkgs.nixlore.dev>
In-Reply-To: <43773@nixpkgs.nixlore.dev>
References: <43773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43773#issuecomment-406095002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43773&attempt_id=bd9a9a2c-5fce-46a1-ae3e-48548b5a118f)

Attempted: elementary-xfce-icon-theme

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed
100   152    0   152    0     0    269      0 --:--:-- --:--:-- --:--:--   269
100 6111k  100 6111k    0     0  2711k      0  0:00:02  0:00:02 --:--:-- 3646k
unpacking source archive /private/tmp/nix-build-source.drv-0/elementary-xfce-0.12.tar.gz
fixed-output derivation produced path '/nix/store/b1syvqjy6dac8hs9lms9xvm5hvlpd2hq-source' with sha256 hash '1md6kfzv4x61s26lw80md7ydv4yqdrh7yk99mnzf0zv6d5nrm2zg' instead of the expected hash '036676443sj4lxm7z211b0br87zdnbrb9z41czfq65r1wwwdf3rq'
copying path '/nix/store/1bhbhavhmwn698d0zdyl9syq1sv7qyb3-cairo-1.15.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ivyfwsrxhxf05xr0wclnb9cx063sp905-pango-1.40.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xa7a9b6mw6bk1n0v016g5jrxkaj6g6d9-gtk+3-3.22.30-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/hp8kvra3hj7ihngls0jndjxlfs31a7lv-elementary-xfce-icon-theme-0.12.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hp8kvra3hj7ihngls0jndjxlfs31a7lv-elementary-xfce-icon-theme-0.12.drv' failed
```
