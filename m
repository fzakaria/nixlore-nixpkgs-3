From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs-migrator: 6 -> 7
Date: Sun, 16 Sep 2018 16:16:52 +0000
Message-ID: <46747.c421789852@nixpkgs.nixlore.dev>
In-Reply-To: <46747@nixpkgs.nixlore.dev>
References: <46747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46747#issuecomment-421789852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46747&attempt_id=8f4d72c4-516d-4a8f-b257-c10a61750ee8)

Attempted: ipfs-migrator

Partial log (click to expand)
```
github.com/ipfs/fs-repo-migrations/ipfs-2-to-3/Godeps/_workspace/src/github.com/whyrusleeping/go-logging
github.com/ipfs/fs-repo-migrations/Godeps/_workspace/src/github.com/anacrolix/utp
github.com/ipfs/fs-repo-migrations/Godeps/_workspace/src/github.com/jbenet/go-multihash
github.com/ipfs/fs-repo-migrations/Godeps/_workspace/src/github.com/jbenet/go-multiaddr
github.com/ipfs/fs-repo-migrations/Godeps/_workspace/src/github.com/jbenet/go-multiaddr-net/utp
github.com/ipfs/fs-repo-migrations/Godeps/_workspace/src/github.com/jbenet/go-multiaddr-net
github.com/ipfs/fs-repo-migrations/sharness/dependencies/pollEndpoint
github.com/ipfs/fs-repo-migrations/stump
builder for '/nix/store/3v433gb5pqhslnn7pp9w1w8bdkkkncg1-ipfs-migrator-1.4.0.drv' failed with exit code 3
error: build of '/nix/store/3v433gb5pqhslnn7pp9w1w8bdkkkncg1-ipfs-migrator-1.4.0.drv' failed
```
