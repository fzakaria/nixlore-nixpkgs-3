From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: ship with development headers
Date: Sun, 25 Feb 2018 18:34:56 +0000
Message-ID: <35568.c368332642@nixpkgs.nixlore.dev>
In-Reply-To: <35568@nixpkgs.nixlore.dev>
References: <35568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35568#issuecomment-368332642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35568&attempt_id=cdac43bf-179f-4d3c-94ed-772b7100095c)

Partial log (click to expand)
```
                 'want_separate_host_toolset': 0,
                 'xcode_version': 0}}
creating config.gypi
creating config.mk
Error running GYP
make: *** [Makefile:664: node-v6.13.0.tar-headers] Error 1
builder for '/nix/store/qb2kr6rcdq5fni2iapqcscfsmcjjk63l-nodejs-headers-6.13.0.tar.gz.drv' failed with exit code 2
cannot build derivation '/nix/store/191xijvga2n8imn1h74lv0lifj0n798c-nodejs-install-headers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8icxavynzkv9238bnlzamf1szzx2y22d-nodejs-6.13.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8icxavynzkv9238bnlzamf1szzx2y22d-nodejs-6.13.0.drv' failed
```
