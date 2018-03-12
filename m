From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-unlimited: fix build with boost 1.66
Date: Mon, 12 Mar 2018 23:46:56 +0000
Message-ID: <36835.c372499370@nixpkgs.nixlore.dev>
In-Reply-To: <36835@nixpkgs.nixlore.dev>
References: <36835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36835#issuecomment-372499370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36835&attempt_id=523479e8-aa13-46f5-84e2-d58062195a17)

Attempted: altcoins.bitcoin-unlimited

Partial log (click to expand)
```
shrinking /nix/store/7nqd9rk6565w49sfrn17lz3vfd2d87sj-bitcoin-unlimited-1.0.2.0/bin/test_bitcoin
shrinking /nix/store/7nqd9rk6565w49sfrn17lz3vfd2d87sj-bitcoin-unlimited-1.0.2.0/bin/bitcoin-tx
shrinking /nix/store/7nqd9rk6565w49sfrn17lz3vfd2d87sj-bitcoin-unlimited-1.0.2.0/bin/bitcoin-cli
shrinking /nix/store/7nqd9rk6565w49sfrn17lz3vfd2d87sj-bitcoin-unlimited-1.0.2.0/bin/bitcoind
shrinking /nix/store/7nqd9rk6565w49sfrn17lz3vfd2d87sj-bitcoin-unlimited-1.0.2.0/lib/libbitcoinconsensus.so.0.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7nqd9rk6565w49sfrn17lz3vfd2d87sj-bitcoin-unlimited-1.0.2.0/lib  /nix/store/7nqd9rk6565w49sfrn17lz3vfd2d87sj-bitcoin-unlimited-1.0.2.0/bin
patching script interpreter paths in /nix/store/7nqd9rk6565w49sfrn17lz3vfd2d87sj-bitcoin-unlimited-1.0.2.0
checking for references to /build in /nix/store/7nqd9rk6565w49sfrn17lz3vfd2d87sj-bitcoin-unlimited-1.0.2.0...
/nix/store/7nqd9rk6565w49sfrn17lz3vfd2d87sj-bitcoin-unlimited-1.0.2.0
```
