From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.8.8 -> 1.8.10
Date: Tue, 12 Jun 2018 06:34:09 +0000
Message-ID: <41868.c396480895@nixpkgs.nixlore.dev>
In-Reply-To: <41868@nixpkgs.nixlore.dev>
References: <41868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41868#issuecomment-396480895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41868&attempt_id=98ae7d0b-8626-4a14-ae70-983cced4bc2c)

Attempted: go-ethereum

Partial log (click to expand)
```
github.com/ethereum/go-ethereum/vendor/github.com/syndtr/goleveldb/leveldb/memdb
github.com/ethereum/go-ethereum/vendor/github.com/elastic/gosigar
github.com/ethereum/go-ethereum/internal/debug
github.com/ethereum/go-ethereum/vendor/golang.org/x/text/encoding/htmlindex
github.com/ethereum/go-ethereum/vendor/golang.org/x/net/html/charset
github.com/ethereum/go-ethereum/vendor/github.com/huin/goupnp
github.com/ethereum/go-ethereum/vendor/github.com/huin/goupnp/dcps/internetgateway1
github.com/ethereum/go-ethereum/vendor/github.com/huin/goupnp/dcps/internetgateway2
builder for '/nix/store/znjzyv5127yvj530xwjaqmkmip1mfipa-go-ethereum-1.8.10.drv' failed with exit code 43
error: build of '/nix/store/znjzyv5127yvj530xwjaqmkmip1mfipa-go-ethereum-1.8.10.drv' failed
```
