From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.phpc(s|bf): 3.3.0 -> 3.3.1
Date: Fri, 27 Jul 2018 06:11:24 +0000
Message-ID: <44143.c408321712@nixpkgs.nixlore.dev>
In-Reply-To: <44143@nixpkgs.nixlore.dev>
References: <44143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44143#issuecomment-408321712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44143&attempt_id=26e95371-c84c-4f3c-a157-22f3e695f39c)

Attempted: phpPackages.phpcbf, phpPackages.phpcs

Partial log (click to expand)
```
100 1111k  100 1111k    0     0  3358k      0 --:--:-- --:--:-- --:--:-- 3358k
copying path '/nix/store/gdjasgil4na1fs4ygq4lc7q9lwjsi9x8-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/2qis35nlk99gp830171xp192vzc2z919-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/033cjd9dvwflpbsdzcv7vg3n4z2578n0-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/jxwpm7f2ibykqhpjpd71y142czll4ayq-phpcbf-3.3.1.drv'...
building '/nix/store/c1zkdc37jlx7pqncr74padlz2gnpiw57-phpcs-3.3.1.drv'...
installing
installing
/nix/store/kgx0q8hbcqa94iqzrsnpzy9gs20qyry0-phpcbf-3.3.1
/nix/store/ibqi24vh1wi1yz3xv1k3c0lp71xfvcqp-phpcs-3.3.1
```
