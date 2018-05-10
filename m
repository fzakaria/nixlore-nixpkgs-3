From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-URI: 1.73 -> 1.74
Date: Thu, 10 May 2018 17:05:20 +0000
Message-ID: <40256.c388118034@nixpkgs.nixlore.dev>
In-Reply-To: <40256@nixpkgs.nixlore.dev>
References: <40256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40256#issuecomment-388118034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40256&attempt_id=b358e508-e20c-4bba-8752-8bf00c2becb7)

Attempted: perlPackages.URI

Partial log (click to expand)
```
cannot build derivation '/nix/store/slabx6dhiw9mcn0p6ikm7pwj7qqpllyq-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l17ys2spwhfdfnk6spkw824wkws846l2-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cx3lmk782n00kvy7pva78pp37db3rqc5-perl-Test-Needs-0.002005.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7viz0mf1cjn6a5qy5hbli61b3csy8vnr-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/abm5950f4xpmnz46wivnnnf08gdm2fns-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vkl8h651x788pcjv09ym49hq2si4rdhf-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/0xpq42ahwbgrg5iijv02pm4yrrk75i5w-curl-7.59.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/wcrb5a5jx3miwq9mc2fh8h0wqv0dc3cx-URI-1.74.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wpnc6225sr43447z0zzbi8vxnpsmpwwl-perl-URI-1.74.drv': 5 dependencies couldn't be built
error: build of '/nix/store/wpnc6225sr43447z0zzbi8vxnpsmpwwl-perl-URI-1.74.drv' failed
```
