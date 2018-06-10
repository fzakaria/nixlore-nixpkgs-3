From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite{,-analyzer}: 2.23.1 -> 2.24.0
Date: Sun, 10 Jun 2018 18:13:51 +0000
Message-ID: <41780.c396069639@nixpkgs.nixlore.dev>
In-Reply-To: <41780@nixpkgs.nixlore.dev>
References: <41780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41780#issuecomment-396069639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41780&attempt_id=6a555963-7f71-4c22-a2b9-401edd3e6e76)

Attempted: sqlite, sqlite-analyzer

Partial log (click to expand)
```
cannot build derivation '/nix/store/5k8cg2bgdg0wqs15cnard8c5g61hychm-unzip-6.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7zd440adp3hgagm85c203rd43m1dky9v-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lkgnd75zfq6na9mxl70r8wajldv9rwls-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1pnjjwmjrx4q7fysk55h4qpx5d9rjhwa-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gma1ryp9ly6hrjnyk752xvj76hq5mm8m-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/banc18769cv00kqk2awdxnzi6bhjv9k2-sqlite-autoconf-3240000.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4byrmbw3ab1m0gbg3fzgl2kw334n3psx-sqlite-src-3240000.zip.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4xav419nj8czqqjwaq2w2bq0v7a2nqsp-sqlite-3.24.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ww6j420ww2inw2892jad51s5dcjxmvnn-sqlite-analyzer-3.24.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/4xav419nj8czqqjwaq2w2bq0v7a2nqsp-sqlite-3.24.0.drv', '/nix/store/ww6j420ww2inw2892jad51s5dcjxmvnn-sqlite-analyzer-3.24.0.drv' failed
```
