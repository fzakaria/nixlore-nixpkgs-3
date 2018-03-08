From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-xt: 0.11G2 -> 0.11H
Date: Thu, 08 Mar 2018 22:17:52 +0000
Message-ID: <36568.c371643834@nixpkgs.nixlore.dev>
In-Reply-To: <36568@nixpkgs.nixlore.dev>
References: <36568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36568#issuecomment-371643834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36568&attempt_id=7604210e-a432-432c-a5bb-6ae87862bdf3)

Partial log (click to expand)
```
shrinking /nix/store/rs2cwvzdn64vizjlhg9635q8zvhqkil2-bitcoin-xt-0.11H/bin/bitcoind
shrinking /nix/store/rs2cwvzdn64vizjlhg9635q8zvhqkil2-bitcoin-xt-0.11H/bin/bitcoin-cli
shrinking /nix/store/rs2cwvzdn64vizjlhg9635q8zvhqkil2-bitcoin-xt-0.11H/bin/bitcoin-qt
shrinking /nix/store/rs2cwvzdn64vizjlhg9635q8zvhqkil2-bitcoin-xt-0.11H/bin/test_bitcoin
shrinking /nix/store/rs2cwvzdn64vizjlhg9635q8zvhqkil2-bitcoin-xt-0.11H/lib/libbitcoinconsensus.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rs2cwvzdn64vizjlhg9635q8zvhqkil2-bitcoin-xt-0.11H/lib  /nix/store/rs2cwvzdn64vizjlhg9635q8zvhqkil2-bitcoin-xt-0.11H/bin 
patching script interpreter paths in /nix/store/rs2cwvzdn64vizjlhg9635q8zvhqkil2-bitcoin-xt-0.11H
checking for references to /tmp/nix-build-bitcoin-xt-0.11H.drv-0 in /nix/store/rs2cwvzdn64vizjlhg9635q8zvhqkil2-bitcoin-xt-0.11H...
/nix/store/rs2cwvzdn64vizjlhg9635q8zvhqkil2-bitcoin-xt-0.11H
```
