From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.6.21 -> 1.8.3
Date: Fri, 08 Jun 2018 12:42:00 +0000
Message-ID: <41684.c395749016@nixpkgs.nixlore.dev>
In-Reply-To: <41684@nixpkgs.nixlore.dev>
References: <41684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41684#issuecomment-395749016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41684&attempt_id=9050c626-4c3a-44bb-9b11-6d27aeb476b7)

Attempted: libupnp

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libupnp-1.8.3.drv-0/source'
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/mkdir -p '/nix/store/xc19g0y3w46waq3iry5kwil9vpwv78s5-libupnp-1.8.3/lib/pkgconfig'
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 libupnp.pc '/nix/store/xc19g0y3w46waq3iry5kwil9vpwv78s5-libupnp-1.8.3/lib/pkgconfig'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libupnp-1.8.3.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libupnp-1.8.3.drv-0/source'
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xc19g0y3w46waq3iry5kwil9vpwv78s5-libupnp-1.8.3/lib
patching script interpreter paths in /nix/store/xc19g0y3w46waq3iry5kwil9vpwv78s5-libupnp-1.8.3
```
