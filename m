From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.1 -> 1.7.2
Date: Wed, 13 Jun 2018 17:34:27 +0000
Message-ID: <41933.c397022125@nixpkgs.nixlore.dev>
In-Reply-To: <41933@nixpkgs.nixlore.dev>
References: <41933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41933#issuecomment-397022125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41933&attempt_id=f218512c-2e49-4d1c-934b-e8db42afd294)

Attempted: unbound

Partial log (click to expand)
```
cannot build derivation '/nix/store/8j5zdncpdpypx666zd3s4qhs4j568vmx-dns-root-data-2017-10-24.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mm1vnmi41pgvvgmz1kcm0bx6qf6b1r41-expat-2.2.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1nq6n3qbb3j4d8imfv7pfxa207nhpjnf-gnum4-1.4.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/198makih3m1bpr1nsnq0jq2yvi4df473-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rc7c4xbji8lzdnb6g89xhf7n06hnzpwk-perl-5.24.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hanzfvcjb6fam0fcn8z3am4v5yvs4wlr-nettle-3.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hhxd0yyh2c5k9a6s0h83ga39212r6lvf-openssl-1.0.2o.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q33g133crm7wbbl0m816hvhnnvml1fp2-libevent-2.1.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bnn19aghsa14q5ks1qx0p3hjhvfclmfp-unbound-1.7.2.drv': 6 dependencies couldn't be built
error: build of '/nix/store/bnn19aghsa14q5ks1qx0p3hjhvfclmfp-unbound-1.7.2.drv' failed
```
