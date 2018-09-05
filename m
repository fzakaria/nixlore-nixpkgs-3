From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix a tiny option bug, make AWS support optional
Date: Wed, 05 Sep 2018 16:48:41 +0000
Message-ID: <46101.c418801058@nixpkgs.nixlore.dev>
In-Reply-To: <46101@nixpkgs.nixlore.dev>
References: <46101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46101#issuecomment-418801058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46101&attempt_id=a3956890-13ec-42ef-8849-2c00c59b16f5)

Attempted: nix

Partial log (click to expand)
```
copying path '/nix/store/zcyrwawzy7akjan636y3nf7iybxd97xk-nix-2.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/0ymmb9mlxrwnfvridv54wh9zk3sn8nv9-aws-sdk-cpp-1.5.17' from 'https://cache.nixos.org'...
copying path '/nix/store/34mngyv1fiqjnzzmjgj0dnf7w6153jia-boost-1.67_0' from 'https://cache.nixos.org'...
copying path '/nix/store/1yjfzzp8pypfzzn4699cich9d6xwci8p-brotli-1.0.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/936fwryxrkhdhjq1ic2h95vx24yc8gls-curl-7.59.0' from 'https://cache.nixos.org'...
copying path '/nix/store/x4pfd1vp87ykgxxqrcn028hzfp70jkjj-libatomic_ops-7.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/kxyg6rxh3w2gk27xmnwii5xgjcahkjjw-libsodium-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/9k1x12sm6rd2bnhg5d6b9x8rkw58m3g1-boehm-gc-7.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/cw6g6ia7q6v5rcih81zfdcjyjbqibisy-nix-2.1' from 'https://cache.nixos.org'...
/nix/store/cw6g6ia7q6v5rcih81zfdcjyjbqibisy-nix-2.1
```
