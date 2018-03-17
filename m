From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.5 -> 1.5.6
Date: Sat, 17 Mar 2018 05:57:59 +0000
Message-ID: <37217.c373896946@nixpkgs.nixlore.dev>
In-Reply-To: <37217@nixpkgs.nixlore.dev>
References: <37217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37217#issuecomment-373896946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37217&attempt_id=716e1292-2cf5-403b-a6b2-416ba698a784)

Attempted: memcached

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 protocol_binary.h '/nix/store/nkmjsaypi9qh3hg858irzb32vca4jghq-memcached-1.5.6/include/memcached'
make[3]: Leaving directory '/private/tmp/nix-build-memcached-1.5.6.drv-0/memcached-1.5.6'
make[2]: Leaving directory '/private/tmp/nix-build-memcached-1.5.6.drv-0/memcached-1.5.6'
make[1]: Leaving directory '/private/tmp/nix-build-memcached-1.5.6.drv-0/memcached-1.5.6'
post-installation fixup
gzipping man pages under /nix/store/nkmjsaypi9qh3hg858irzb32vca4jghq-memcached-1.5.6/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nkmjsaypi9qh3hg858irzb32vca4jghq-memcached-1.5.6/bin
patching script interpreter paths in /nix/store/nkmjsaypi9qh3hg858irzb32vca4jghq-memcached-1.5.6
/nix/store/nkmjsaypi9qh3hg858irzb32vca4jghq-memcached-1.5.6
```
