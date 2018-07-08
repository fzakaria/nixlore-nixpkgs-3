From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-prompt: 0.11.1 -> 0.11.2
Date: Sun, 08 Jul 2018 11:16:53 +0000
Message-ID: <43194.c403280467@nixpkgs.nixlore.dev>
In-Reply-To: <43194@nixpkgs.nixlore.dev>
References: <43194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43194#issuecomment-403280467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43194&attempt_id=fa6711be-2c46-4ac6-bc19-f0bffb13aace)

Attempted: http-prompt

Partial log (click to expand)
```
copying path '/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3' from 'https://cache.nixos.org'...
copying path '/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15' from 'https://cache.nixos.org'...
copying path '/nix/store/21i2lpxrlmp79kcwnp2n8h3y64k3m6h6-hook' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
acquiring/releasing lock: Resource deadlock avoided
cannot build derivation '/nix/store/rkgvhbr4wvyh44vyhyjd1fw25170a7a5-source.drv': 2 dependencies couldn't be built
copying path '/nix/store/bcfajhych2830zy44a8q7g9wkjmbalc4-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/qmm2nb9kizba06zfpqnj23a55bvbzrbj-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/ba41g0lb04rzl3023aakls1hzd5xyp1q-http-prompt-0.11.2.drv': 12 dependencies couldn't be built
error: build of '/nix/store/ba41g0lb04rzl3023aakls1hzd5xyp1q-http-prompt-0.11.2.drv' failed
```
