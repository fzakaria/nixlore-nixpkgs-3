From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.6 -> 1.5.7
Date: Sat, 31 Mar 2018 10:24:43 +0000
Message-ID: <38201.c377682920@nixpkgs.nixlore.dev>
In-Reply-To: <38201@nixpkgs.nixlore.dev>
References: <38201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38201#issuecomment-377682920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38201&attempt_id=0af32e56-df9a-43a7-8fba-86399ad9c19f)

Attempted: memcached

Partial log (click to expand)
```
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 protocol_binary.h '/nix/store/934jn509xi3c6jj428nz7yh2fjvk4mlp-memcached-1.5.7/include/memcached'
make[3]: Leaving directory '/private/tmp/nix-build-memcached-1.5.7.drv-0/memcached-1.5.7'
make[2]: Leaving directory '/private/tmp/nix-build-memcached-1.5.7.drv-0/memcached-1.5.7'
make[1]: Leaving directory '/private/tmp/nix-build-memcached-1.5.7.drv-0/memcached-1.5.7'
post-installation fixup
gzipping man pages under /nix/store/934jn509xi3c6jj428nz7yh2fjvk4mlp-memcached-1.5.7/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/934jn509xi3c6jj428nz7yh2fjvk4mlp-memcached-1.5.7/bin
patching script interpreter paths in /nix/store/934jn509xi3c6jj428nz7yh2fjvk4mlp-memcached-1.5.7
/nix/store/934jn509xi3c6jj428nz7yh2fjvk4mlp-memcached-1.5.7
```
