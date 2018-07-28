From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: don't use /tmp for the tests on darwin
Date: Sat, 28 Jul 2018 14:17:46 +0000
Message-ID: <44177.c408610912@nixpkgs.nixlore.dev>
In-Reply-To: <44177@nixpkgs.nixlore.dev>
References: <44177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44177#issuecomment-408610912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44177&attempt_id=c810b723-0eae-49dd-b046-2e1976c43e57)

Attempted: nix

Partial log (click to expand)
```
copying path '/nix/store/24lywswqniwsrz92invh0i6ysaz2bgg7-nix-2.0.4-man' from 'https://cache.nixos.org'...
copying path '/nix/store/3q8mdmbpvn4zpkx2ixrb1ls939zgz5s8-brotli-1.0.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/2bajx9jvbgjzrjh3h0aphvflclc9rh4w-libatomic_ops-7.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/fs33xqy4awdbc6r0wi3xgv91is9kzkxm-aws-sdk-cpp-1.4.82' from 'https://cache.nixos.org'...
copying path '/nix/store/gh06gifny788hxl07vs4c3664yflll8n-curl-7.59.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hyfx48h6lqnbjfliyvi4xfy0768a34il-libseccomp-2.3.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/s599b2lfp1dzyz0z98s9smdgdxdgikj1-libsodium-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/5fj9l8ism40c590qmkmwiyfz9v0ixz5c-boehm-gc-7.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/bqcxplc7kan2y2xc97arq7k3lvd1c4gk-nix-2.0.4' from 'https://cache.nixos.org'...
/nix/store/bqcxplc7kan2y2xc97arq7k3lvd1c4gk-nix-2.0.4
```
