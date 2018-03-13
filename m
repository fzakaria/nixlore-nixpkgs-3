From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altcoins.bitcoin-unlimited: 1.0.2.0 - > 1.0.3.0
Date: Tue, 13 Mar 2018 08:28:15 +0000
Message-ID: <36715.c372584791@nixpkgs.nixlore.dev>
In-Reply-To: <36715@nixpkgs.nixlore.dev>
References: <36715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36715#issuecomment-372584791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36715&attempt_id=1d6196b7-a6c2-4a86-bf1d-2574b4994485)

Attempted: altcoins.bitcoin-unlimited

Partial log (click to expand)
```
shrinking /nix/store/zsrg1ljcqgq4yca3qhdqmmcnlp33v9i6-bitcoin-unlimited-1.0.3.0/bin/test_bitcoin
shrinking /nix/store/zsrg1ljcqgq4yca3qhdqmmcnlp33v9i6-bitcoin-unlimited-1.0.3.0/bin/bitcoin-tx
shrinking /nix/store/zsrg1ljcqgq4yca3qhdqmmcnlp33v9i6-bitcoin-unlimited-1.0.3.0/bin/bitcoin-cli
shrinking /nix/store/zsrg1ljcqgq4yca3qhdqmmcnlp33v9i6-bitcoin-unlimited-1.0.3.0/bin/bitcoind
shrinking /nix/store/zsrg1ljcqgq4yca3qhdqmmcnlp33v9i6-bitcoin-unlimited-1.0.3.0/lib/libbitcoinconsensus.so.0.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zsrg1ljcqgq4yca3qhdqmmcnlp33v9i6-bitcoin-unlimited-1.0.3.0/lib  /nix/store/zsrg1ljcqgq4yca3qhdqmmcnlp33v9i6-bitcoin-unlimited-1.0.3.0/bin
patching script interpreter paths in /nix/store/zsrg1ljcqgq4yca3qhdqmmcnlp33v9i6-bitcoin-unlimited-1.0.3.0
checking for references to /build in /nix/store/zsrg1ljcqgq4yca3qhdqmmcnlp33v9i6-bitcoin-unlimited-1.0.3.0...
/nix/store/zsrg1ljcqgq4yca3qhdqmmcnlp33v9i6-bitcoin-unlimited-1.0.3.0
```
