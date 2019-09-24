From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decred: 1.1.2 -> 1.5.0
Date: Tue, 24 Sep 2019 09:56:21 +0000
Message-ID: <68798.c534485459@nixpkgs.nixlore.dev>
In-Reply-To: <68798@nixpkgs.nixlore.dev>
References: <68798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68798#issuecomment-534485459
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get different checksums for both:

```
error: build of '/nix/store/6w4icww6xjwzp5xqx25xac2i9f1b79y1-dcrd-1.4.0-go-modules.drv' on 'ssh://nix@rose.r' failed: hash mismatch in fixed-output derivation
'/nix/store/nc2jxm1dc8pqg33hv6v379xzagp93ikl-dcrd-1.4.0-go-modules':
  wanted: sha256:0wm3n6c0s1nc9blaahwmd4cc6xna3xj1jpygy98gifb6c16n0nvw
  got:    sha256:02i3s7h2z0l4sqbl31j82dq6pgqr0i7c2rqjblcfi08bvqnqkgi7

  hash mismatch in fixed-output derivation '/nix/store/kqc7aplw8k1lqzzjb3mdv7hfw4ggb9fh-dcrwallet-1.4.1-go-modules':
    wanted: sha256:122cf4szwv3sm3kca7n23h34jkql7pz4yi0hiwqr9kkb46z2a3v6
    got:    sha256:11cqdppa3fx9g3cj086imn64dscm9jawnp5q88gzlbfzy0w6inyq
```
