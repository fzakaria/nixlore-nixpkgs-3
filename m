From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.7.2 -> 1.7.4
Date: Wed, 08 Aug 2018 19:04:33 +0000
Message-ID: <44732.c411517316@nixpkgs.nixlore.dev>
In-Reply-To: <44732@nixpkgs.nixlore.dev>
References: <44732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44732#issuecomment-411517316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44732&attempt_id=808337e0-66a2-4848-b909-9a8b1f0141db)

Attempted: opendht

Partial log (click to expand)
```
copying path '/nix/store/7gjikbp6s2ywz8r28diz6r49aqajb07g-gmp-6.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/0gahyl2dnjja8648z17jxf47wlb7vsky-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/v5x8jv32vf9lhv92pwn9mg6pqm0s6z8x-readline-6.3p08' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/l0z31abwgmvzylbwjmxiq9i4rabx5liy-source.drv': 4 dependencies couldn't be built
copying path '/nix/store/89iq9zg2w4rh3q1a8hhz9cf8hnihs89c-gmp-6.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ma2xigz608i48az2lnn9ss6sax0hk03p-nettle-3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/7w08d73i3gf1caqhjj2qkrf8a3iv5x5c-nettle-3.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f4kfd98g7yffxhjflzb3hna32yxphwwy-unbound-1.7.3-lib' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/fr37ql2jg47hdbc9zpj9k95dqi0ijwma-opendht-1.7.4.drv': 8 dependencies couldn't be built
error: build of '/nix/store/fr37ql2jg47hdbc9zpj9k95dqi0ijwma-opendht-1.7.4.drv' failed
```
