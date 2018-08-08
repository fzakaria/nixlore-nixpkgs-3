From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.22 -> 4.1.23
Date: Wed, 08 Aug 2018 19:04:38 +0000
Message-ID: <44737.c411517351@nixpkgs.nixlore.dev>
In-Reply-To: <44737@nixpkgs.nixlore.dev>
References: <44737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44737#issuecomment-411517351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44737&attempt_id=09a95171-de01-41fb-9199-c9751e0a53c6)

Attempted: nsd

Partial log (click to expand)
```
copying path '/nix/store/7dvq2phf5520wgn2xqq0hbpq2d5iq82d-findutils-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
acquiring/releasing lock: Resource deadlock avoided
acquiring/releasing lock: Resource deadlock avoided
cannot build derivation '/nix/store/lx7vk2kmckh3mll5ykz6lmbxpmd7aqrl-nsd-4.1.23.tar.gz.drv': 2 dependencies couldn't be built
copying path '/nix/store/lg1xj4w90yfaj696f15kanlfgd6ks9v2-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/fsskx0fm0ycmvp1wl2lhq4hghykkhi0q-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/4m67mdwqiw0p0nbwv2jqyjlrsn17dqpk-nsd-4.1.23.drv': 4 dependencies couldn't be built
error: build of '/nix/store/4m67mdwqiw0p0nbwv2jqyjlrsn17dqpk-nsd-4.1.23.drv' failed
```
