From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Fri, 06 Jul 2018 09:56:30 +0000
Message-ID: <42937.c402988066@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#issuecomment-402988066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42937&attempt_id=198763d1-b504-429f-a0b6-508cfc4493da)

Attempted: holochain-go

Partial log (click to expand)
```
github.com/opentracing/opentracing-go/ext
github.com/ipfs/go-log/tracer/wire
github.com/libp2p/go-libp2p-crypto/pb
github.com/libp2p/go-libp2p-crypto
github.com/ipfs/go-log/tracer
github.com/ipfs/go-log
github.com/libp2p/go-libp2p-peer
github.com/holochain/holochain-proto/peerqueue
builder for '/nix/store/n5vgfhh09kmy70iib97c4057f1h5l49x-holochain-go0.1.0-alpha.drv' failed with exit code 8
error: build of '/nix/store/n5vgfhh09kmy70iib97c4057f1h5l49x-holochain-go0.1.0-alpha.drv' failed
```
