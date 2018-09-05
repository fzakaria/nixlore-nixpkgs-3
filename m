From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix a tiny option bug, make AWS support optional
Date: Wed, 05 Sep 2018 16:48:51 +0000
Message-ID: <46101.c418801126@nixpkgs.nixlore.dev>
In-Reply-To: <46101@nixpkgs.nixlore.dev>
References: <46101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46101#issuecomment-418801126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46101&attempt_id=fa58d286-1448-4783-b0af-120c1109d6a0)

Attempted: nix

Partial log (click to expand)
```
copying path '/nix/store/r7gk5w5i5qq4j44aazl4dbmvjn5p8v1c-busybox-1.29.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r2ia0rfv30q4p5fq8n2jqywm7qqn2ns6-aws-sdk-cpp-1.5.17' from 'https://cache.nixos.org'...
copying path '/nix/store/wj2dq821lvjn297nrwl53bzf6xcacj4g-brotli-1.0.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ir8xfvrc777i875k3ygxjlf3ykj1nsgh-curl-7.59.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xx66h292ncly0fd692dwm644avi6raip-libatomic_ops-7.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/shza3baza0x5mzblnglyr0a412g91bzf-libsodium-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/jp63h2k6qi885w19h9qz62g8kca0r74i-boehm-gc-7.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/2plv4r5pkgh4p7443ahii1da2386rgzj-nix-2.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/yl12ga4svrrq7qmzyxhig2mmrf0wmql6-nix-2.1' from 'https://cache.nixos.org'...
/nix/store/yl12ga4svrrq7qmzyxhig2mmrf0wmql6-nix-2.1
```
