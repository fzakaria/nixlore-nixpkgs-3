From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.381 -> 1.9.0.391
Date: Mon, 30 Jul 2018 23:34:15 +0000
Message-ID: <44240.c409045813@nixpkgs.nixlore.dev>
In-Reply-To: <44240@nixpkgs.nixlore.dev>
References: <44240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44240#issuecomment-409045813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44240&attempt_id=aee4aaed-ea64-4f7a-a91f-a41cdb191764)

Attempted: clojure

Partial log (click to expand)
```
cannot build derivation '/nix/store/r6zsjgjb0svaqrwc5hmf82f135qalvli-freetype-2.9.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/892lcqjw1zh2nsv84gkwvlnlpz7s5rcs-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/acwk0h6fjkfrf68sa1hvxm4iw65sgycy-rlwrap-0.43.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/w4n4vjakqjz3a65f59hx8nqxh3hr1523-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ssrww5b810b92b21ihn3wkgyyam4s3ff-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/nybi7x0079gdgmrfi839fya25ljk232h-zulu1.8.0_121-8.20.0.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jv3r1rsxnzsd9iyhdrqxk2xsa9p04bn5-curl-7.61.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/n4myc5hjjq65aga79cxs5ifpj7817q79-clojure-tools-1.9.0.391.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ba97flfrd9cz99lk6whd4xciwzzxrc50-clojure-1.9.0.391.drv': 6 dependencies couldn't be built
error: build of '/nix/store/ba97flfrd9cz99lk6whd4xciwzzxrc50-clojure-1.9.0.391.drv' failed
```
