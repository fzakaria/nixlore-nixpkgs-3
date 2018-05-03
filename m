From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc49: backport retpoline support
Date: Thu, 03 May 2018 10:56:28 +0000
Message-ID: <39914.c386258037@nixpkgs.nixlore.dev>
In-Reply-To: <39914@nixpkgs.nixlore.dev>
References: <39914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39914#issuecomment-386258037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39914&attempt_id=a5b54eec-6ec5-42f7-8213-c48b484eb4d0)

Attempted: gcc49

Partial log (click to expand)
```
acquiring/releasing lock: Resource deadlock avoided
copying path '/nix/store/ym752fxjrqvj42fd5qcmbdw3hnq44iwg-gmp-6.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dyybm0d8hadwm6zmxjslb8hjgm21psm4-isl-0.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ix6j7wwy3avx6rrczq4wnfcn5rarhk3f-mpfr-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/6k6hzkgwa0pc41a6xvw9rkmk13paflhw-mpfr-3.1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fri98sbc2yfhzb4lbza5arj1s89gwikb-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5m1hc2sd9s4497lf2gzxvqbs16why22a-cloog-0.18.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/bc4g4zbnvwkl9wh40b98kfy0mz0r1b93-gcc-4.9.4.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/0g803mypjmb45wki7inl6qyvmk093qsv-gcc-wrapper-4.9.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0g803mypjmb45wki7inl6qyvmk093qsv-gcc-wrapper-4.9.4.drv' failed
```
