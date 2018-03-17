From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin: 3.4.0 -> 3.5.0
Date: Sat, 17 Mar 2018 03:03:10 +0000
Message-ID: <37206.c373889762@nixpkgs.nixlore.dev>
In-Reply-To: <37206@nixpkgs.nixlore.dev>
References: <37206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37206#issuecomment-373889762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37206&attempt_id=78a64908-0c46-48b7-baf5-f1d72282e6fd)

Attempted: libbitcoin

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/ndirqdk9f5dv4f95bw36kixmjnb0qgmx-libbitcoin-3.5.0/include/bitcoin/bitcoin/wallet'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 include/bitcoin/bitcoin/wallet/bitcoin_uri.hpp include/bitcoin/bitcoin/wallet/dictionary.hpp include/bitcoin/bitcoin/wallet/ec_private.hpp include/bitcoin/bitcoin/wallet/ec_public.hpp include/bitcoin/bitcoin/wallet/ek_private.hpp include/bitcoin/bitcoin/wallet/ek_public.hpp include/bitcoin/bitcoin/wallet/ek_token.hpp include/bitcoin/bitcoin/wallet/encrypted_keys.hpp include/bitcoin/bitcoin/wallet/hd_private.hpp include/bitcoin/bitcoin/wallet/hd_public.hpp include/bitcoin/bitcoin/wallet/message.hpp include/bitcoin/bitcoin/wallet/mini_keys.hpp include/bitcoin/bitcoin/wallet/mnemonic.hpp include/bitcoin/bitcoin/wallet/payment_address.hpp include/bitcoin/bitcoin/wallet/qrcode.hpp include/bitcoin/bitcoin/wallet/select_outputs.hpp include/bitcoin/bitcoin/wallet/stealth_address.hpp include/bitcoin/bitcoin/wallet/stealth_receiver.hpp include/bitcoin/bitcoin/wallet/stealth_sender.hpp include/bitcoin/bitcoin/wallet/uri.hpp include/bitcoin/bitcoin/wallet/uri_reader.hpp '/nix/store/ndirqdk9f5dv4f95bw36kixmjnb0qgmx-libbitcoin-3.5.0/include/bitcoin/bitcoin/wallet'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/ndirqdk9f5dv4f95bw36kixmjnb0qgmx-libbitcoin-3.5.0/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 libbitcoin.pc '/nix/store/ndirqdk9f5dv4f95bw36kixmjnb0qgmx-libbitcoin-3.5.0/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-libbitcoin-3.5.0.drv-0/source'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ndirqdk9f5dv4f95bw36kixmjnb0qgmx-libbitcoin-3.5.0/lib
patching script interpreter paths in /nix/store/ndirqdk9f5dv4f95bw36kixmjnb0qgmx-libbitcoin-3.5.0
/nix/store/ndirqdk9f5dv4f95bw36kixmjnb0qgmx-libbitcoin-3.5.0
```
