From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Thu, 10 May 2018 19:56:01 +0000
Message-ID: <40040.c388166898@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-388166898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=ea22f5e6-fafc-43be-8a0a-ed6e5f73dc92)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
cannot build derivation '/nix/store/slabx6dhiw9mcn0p6ikm7pwj7qqpllyq-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l17ys2spwhfdfnk6spkw824wkws846l2-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7viz0mf1cjn6a5qy5hbli61b3csy8vnr-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/abm5950f4xpmnz46wivnnnf08gdm2fns-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vkl8h651x788pcjv09ym49hq2si4rdhf-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/0xpq42ahwbgrg5iijv02pm4yrrk75i5w-curl-7.59.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/s3r2gg233k0sfd0p1sdy9wvqpc52l7kr-config.guess?id=b75cdc942a6172f63b34faf642b8c797239f6776.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jr74ck5ic60l9y0cs4bksnl56zj0xicl-config.sub?id=b75cdc942a6172f63b34faf642b8c797239f6776.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/h0lb6pyhs9sa5m536qai8dy9frcydand-gnu-config-2016-12-31.drv': 4 dependencies couldn't be built
error: build of '/nix/store/h0lb6pyhs9sa5m536qai8dy9frcydand-gnu-config-2016-12-31.drv', '/nix/store/nhq6iw64lfnslbdp7y24zinyhm7cy87k-binutils-wrapper-2.30.drv' failed
```
