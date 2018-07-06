From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Fri, 06 Jul 2018 09:40:02 +0000
Message-ID: <42937.c402984081@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#issuecomment-402984081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42937&attempt_id=a7e2293c-512c-4af2-a4b1-9ed4a7478662)

Attempted: holochain-go

Partial log (click to expand)
```
github.com/libp2p/go-libp2p-crypto
golang.org/x/crypto/sha3
github.com/ipfs/go-log/tracer
github.com/multiformats/go-multihash
github.com/ipfs/go-log
github.com/libp2p/go-libp2p-peer
github.com/holochain/holochain-proto/hash
github.com/holochain/holochain-proto/peerqueue
builder for '/nix/store/salvhdi2bzrrm9yd0p0hz4z59650aylq-holochain-go0.1.0-alpha.drv' failed with exit code 8
error: build of '/nix/store/salvhdi2bzrrm9yd0p0hz4z59650aylq-holochain-go0.1.0-alpha.drv' failed
```
