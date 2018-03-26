From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-network: 3.4.0 -> 3.5.0
Date: Mon, 26 Mar 2018 00:15:12 +0000
Message-ID: <37817.c376015485@nixpkgs.nixlore.dev>
In-Reply-To: <37817@nixpkgs.nixlore.dev>
References: <37817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37817#issuecomment-376015485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37817&attempt_id=4ee12631-54e7-4ce9-ad64-c5b4be63137d)

Attempted: libbitcoin-network

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/lr9pd405klnmxhmz4c8zmw7wag53hjy9-libbitcoin-network-3.5.0/include/bitcoin/network/sessions'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 include/bitcoin/network/sessions/session.hpp include/bitcoin/network/sessions/session_batch.hpp include/bitcoin/network/sessions/session_inbound.hpp include/bitcoin/network/sessions/session_manual.hpp include/bitcoin/network/sessions/session_outbound.hpp include/bitcoin/network/sessions/session_seed.hpp '/nix/store/lr9pd405klnmxhmz4c8zmw7wag53hjy9-libbitcoin-network-3.5.0/include/bitcoin/network/sessions'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/lr9pd405klnmxhmz4c8zmw7wag53hjy9-libbitcoin-network-3.5.0/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 libbitcoin-network.pc '/nix/store/lr9pd405klnmxhmz4c8zmw7wag53hjy9-libbitcoin-network-3.5.0/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-libbitcoin-network-3.5.0.drv-0/source'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lr9pd405klnmxhmz4c8zmw7wag53hjy9-libbitcoin-network-3.5.0/lib
patching script interpreter paths in /nix/store/lr9pd405klnmxhmz4c8zmw7wag53hjy9-libbitcoin-network-3.5.0
/nix/store/lr9pd405klnmxhmz4c8zmw7wag53hjy9-libbitcoin-network-3.5.0
```
