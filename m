From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-client: 3.4.0 -> 3.5.0
Date: Sat, 17 Mar 2018 03:16:22 +0000
Message-ID: <37207.c373890451@nixpkgs.nixlore.dev>
In-Reply-To: <37207@nixpkgs.nixlore.dev>
References: <37207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37207#issuecomment-373890451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37207&attempt_id=1070d271-144c-4f80-aa54-95c4d031357b)

Attempted: libbitcoin-client

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/0x0x6y1ynwbzmnhpv00llr6w87bxcpmy-libbitcoin-client-3.5.0/include/bitcoin/client'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 include/bitcoin/client/dealer.hpp include/bitcoin/client/define.hpp include/bitcoin/client/obelisk_client.hpp include/bitcoin/client/proxy.hpp include/bitcoin/client/socket_stream.hpp include/bitcoin/client/stream.hpp include/bitcoin/client/version.hpp '/nix/store/0x0x6y1ynwbzmnhpv00llr6w87bxcpmy-libbitcoin-client-3.5.0/include/bitcoin/client'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/0x0x6y1ynwbzmnhpv00llr6w87bxcpmy-libbitcoin-client-3.5.0/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 libbitcoin-client.pc '/nix/store/0x0x6y1ynwbzmnhpv00llr6w87bxcpmy-libbitcoin-client-3.5.0/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-libbitcoin-client-3.5.0.drv-0/source'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0x0x6y1ynwbzmnhpv00llr6w87bxcpmy-libbitcoin-client-3.5.0/lib
patching script interpreter paths in /nix/store/0x0x6y1ynwbzmnhpv00llr6w87bxcpmy-libbitcoin-client-3.5.0
/nix/store/0x0x6y1ynwbzmnhpv00llr6w87bxcpmy-libbitcoin-client-3.5.0
```
