From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.25.0 -> 0.25.1; mint 0.1.0 -> 0.2.0
Date: Tue, 31 Jul 2018 00:05:16 +0000
Message-ID: <44237.c409051002@nixpkgs.nixlore.dev>
In-Reply-To: <44237@nixpkgs.nixlore.dev>
References: <44237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44237#issuecomment-409051002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44237&attempt_id=91121da8-9834-4f6f-a8de-66991a413cc9)

Attempted: shards, crystal

The following builds were skipped because they don't evaluate on x86_64-darwin: mint

Partial log (click to expand)
```
cannot build derivation '/nix/store/892lcqjw1zh2nsv84gkwvlnlpz7s5rcs-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/flxd4fgx73cl9ljq65p06rsicczvm71v-libevent-2.1.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/w4n4vjakqjz3a65f59hx8nqxh3hr1523-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ssrww5b810b92b21ihn3wkgyyam4s3ff-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jv3r1rsxnzsd9iyhdrqxk2xsa9p04bn5-curl-7.61.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/sdjjzf350rqsjyr4ci9p4d12mxfljfm3-0.25.1.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nyhjacapy6v4fyrn9d42b2vq9965b684-crystal-0.25.1-1-darwin-x86_64.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bwj20zlb5av2i4qb9w9dy6rzhw7kh4bz-crystal-0.25.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/0l4930fvpjb48p709jg6h722qribpr50-shards-0.8.1.drv': 5 dependencies couldn't be built
error: build of '/nix/store/0l4930fvpjb48p709jg6h722qribpr50-shards-0.8.1.drv', '/nix/store/bwj20zlb5av2i4qb9w9dy6rzhw7kh4bz-crystal-0.25.1.drv' failed
```
