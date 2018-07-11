From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoPackage: Dont copy sources to $out
Date: Wed, 11 Jul 2018 12:59:27 +0000
Message-ID: <43328.c404159870@nixpkgs.nixlore.dev>
In-Reply-To: <43328@nixpkgs.nixlore.dev>
References: <43328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43328#issuecomment-404159870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43328&attempt_id=ca5566ef-4840-4d9f-b34a-6f88073b3227)

Attempted: go-ethereum

Partial log (click to expand)
```
github.com/ethereum/go-ethereum/eth/downloader
github.com/ethereum/go-ethereum/internal/ethapi
github.com/ethereum/go-ethereum/miner
github.com/ethereum/go-ethereum/eth/tracers
github.com/ethereum/go-ethereum/eth
github.com/ethereum/go-ethereum/les
github.com/ethereum/go-ethereum/ethstats
github.com/ethereum/go-ethereum/cmd/faucet
builder for '/nix/store/kcvg0gjwzfj32ihbxqyw7bkix31s4j1k-go-ethereum-1.8.11.drv' failed with exit code 45
error: build of '/nix/store/kcvg0gjwzfj32ihbxqyw7bkix31s4j1k-go-ethereum-1.8.11.drv' failed
```
