From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Uclibc 18.03
Date: Thu, 10 May 2018 04:47:05 +0000
Message-ID: <40269.c387950809@nixpkgs.nixlore.dev>
In-Reply-To: <40269@nixpkgs.nixlore.dev>
References: <40269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40269#issuecomment-387950809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40269&attempt_id=e121c01f-f1c0-4c17-b37d-46b5afa6a44a)

Attempted: xbursttools

The following builds were skipped because they don't evaluate on x86_64-darwin: uclibc

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-mipsel-unknown-linux-uclibc-binutils-2.28.1.drv-0/binutils-2.28.1/binutils'
make[2]: Leaving directory '/private/tmp/nix-build-mipsel-unknown-linux-uclibc-binutils-2.28.1.drv-0/binutils-2.28.1/binutils'
make[1]: Leaving directory '/private/tmp/nix-build-mipsel-unknown-linux-uclibc-binutils-2.28.1.drv-0/binutils-2.28.1'
make: *** [Makefile:881: all] Error 2
builder for '/nix/store/yr1h8spn1cq3khrjdjg7zivh87pajmxg-mipsel-unknown-linux-uclibc-binutils-2.28.1.drv' failed with exit code 2
cannot build derivation '/nix/store/z9s3jc8v58rjzd2lffka8xa6vksqa632-mipsel-unknown-linux-uclibc-mipsel-unknown-linux-uclibc-binutils-wrapper-2.28.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w2q18xxg0wj6lnjcykpl1lgjmlcgkzcm-gcc-7.3.0-mipsel-unknown-linux-uclibc-stage-static.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zaqllxdq9xqgjw4xwsz6sflsmv8kxbi3-mipsel-unknown-linux-uclibc-gcc-cross-wrapper-7.3.0-mipsel-unknown-linux-uclibc-stage-static.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hqyg2364yhm42hcl1kcpr3n3xfnvklqb-xburst-tools-2011-12-26.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hqyg2364yhm42hcl1kcpr3n3xfnvklqb-xburst-tools-2011-12-26.drv' failed
```
