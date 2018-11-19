From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.7 -> 1.47.8
Date: Mon, 19 Nov 2018 15:31:33 +0000
Message-ID: <50729.c439933152@nixpkgs.nixlore.dev>
In-Reply-To: <50729@nixpkgs.nixlore.dev>
References: <50729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50729#issuecomment-439933152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50729&attempt_id=1965963e-044f-40d0-9508-7d2552ed4b32)

Attempted: help2man

Partial log (click to expand)
```
cannot build derivation '/nix/store/372n5gnp6088yk92cikmdnsrqh6gb1zq-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pna9s3cspkkx7qfbwl09dblwjgwn08hq-cctools-binutils-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5rzbmkg7za1rqbcv7blhjj0gqjwklcdh-cctools-binutils-darwin-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w2j5zljrlpj07cgc4hq5xw0kl97b9hp4-clang-wrapper-5.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9y8c66lbibw5hic2bnc7pzpgkvc5pwwk-stdenv-darwin.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9yw97limymq17a90q3wny5fc8r5qqh88-gettext-0.19.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8dq4z2kkn20vfb1wiyj8jwj64l7hikqd-perl-5.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hjzfj03ym2kn4kmns52hg0604cqm55lc-perl5.28.0-gettext-1.07.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mq6cchi1fqhxv95ji414x3b4c9pn300x-help2man-1.47.8.drv': 4 dependencies couldn't be built
error: build of '/nix/store/mq6cchi1fqhxv95ji414x3b4c9pn300x-help2man-1.47.8.drv' failed
```
