From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: don't use /tmp for the tests on darwin
Date: Sat, 28 Jul 2018 14:17:57 +0000
Message-ID: <44177.c408610924@nixpkgs.nixlore.dev>
In-Reply-To: <44177@nixpkgs.nixlore.dev>
References: <44177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44177#issuecomment-408610924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44177&attempt_id=2487b9bd-d56f-4695-8388-3e7cbc4f88cd)

Attempted: nix

Partial log (click to expand)
```
copying path '/nix/store/13a0mnwjpnmnw2j7hbx36ymsaww7lhkq-aws-sdk-cpp-1.4.82' from 'https://cache.nixos.org'...
copying path '/nix/store/dy0nwzf4bm55jhqdlw8bkghwlphgfk5l-brotli-1.0.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/fq99v0kqnzam9giiqfzb8nk933kq76xq-curl-7.59.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qpgbq42mqj31qcwg9a0mw4f5ghix2acc-libatomic_ops-7.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/874wjmaac53rrck4y8x1n6fkpvb8l51r-libseccomp-2.3.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/038grnjcqsglskc206fvykm92ly5d9vn-boehm-gc-7.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/gqbkz09hn8mji1lcl3488ylwiz56wigx-libsodium-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/xrw9rl66x0f0zrb3d5bkxfsj2qmq0llj-nix-2.0.4-man' from 'https://cache.nixos.org'...
copying path '/nix/store/xw48y287yp080b7pbdp4ckwn0m50smw8-nix-2.0.4' from 'https://cache.nixos.org'...
/nix/store/xw48y287yp080b7pbdp4ckwn0m50smw8-nix-2.0.4
```
