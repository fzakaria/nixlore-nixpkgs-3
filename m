From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Fri, 06 Jul 2018 12:32:34 +0000
Message-ID: <42937.c403020514@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#issuecomment-403020514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42937&attempt_id=793f3eea-685b-4234-b289-b9e3fe1a836d)

Attempted: holochain-go

Partial log (click to expand)
```
github.com/libp2p/go-libp2p-crypto/pb
github.com/ipfs/go-log/tracer/wire
github.com/libp2p/go-libp2p-crypto
github.com/ipfs/go-log/tracer
github.com/ipfs/go-log
github.com/libp2p/go-libp2p-peer
github.com/holochain/holochain-proto/hash
github.com/holochain/holochain-proto/peerqueue
builder for '/nix/store/s4s4ca40rbf4fn2hkv647bjpdnip4wmg-holochain-go0.1.0-alpha.drv' failed with exit code 8
error: build of '/nix/store/s4s4ca40rbf4fn2hkv647bjpdnip4wmg-holochain-go0.1.0-alpha.drv' failed
```
