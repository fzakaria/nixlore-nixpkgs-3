From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cassandra-driver: 3.6.0 -> 3.15.1
Date: Wed, 24 Oct 2018 14:39:57 +0000
Message-ID: <49018.c432685393@nixpkgs.nixlore.dev>
In-Reply-To: <49018@nixpkgs.nixlore.dev>
References: <49018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49018#issuecomment-432685393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49018&attempt_id=18ecc687-10a6-48c7-9156-af114af7239a)

Attempted: python36Packages.cassandra-driver

Partial log (click to expand)
```
shrinking /nix/store/11y0qdcwzl3vd9a6iblaad7lqd4pxbmv-python3.6-cassandra-driver-3.15.1/lib/python3.6/site-packages/cassandra/cmurmur3.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/11y0qdcwzl3vd9a6iblaad7lqd4pxbmv-python3.6-cassandra-driver-3.15.1/lib/python3.6/site-packages/cassandra/metadata.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/11y0qdcwzl3vd9a6iblaad7lqd4pxbmv-python3.6-cassandra-driver-3.15.1/lib/python3.6/site-packages/cassandra/cython_utils.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/11y0qdcwzl3vd9a6iblaad7lqd4pxbmv-python3.6-cassandra-driver-3.15.1/lib/python3.6/site-packages/cassandra/row_parser.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/11y0qdcwzl3vd9a6iblaad7lqd4pxbmv-python3.6-cassandra-driver-3.15.1/lib/python3.6/site-packages/cassandra/protocol.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/11y0qdcwzl3vd9a6iblaad7lqd4pxbmv-python3.6-cassandra-driver-3.15.1/lib
patching script interpreter paths in /nix/store/11y0qdcwzl3vd9a6iblaad7lqd4pxbmv-python3.6-cassandra-driver-3.15.1
checking for references to /build in /nix/store/11y0qdcwzl3vd9a6iblaad7lqd4pxbmv-python3.6-cassandra-driver-3.15.1...
/nix/store/11y0qdcwzl3vd9a6iblaad7lqd4pxbmv-python3.6-cassandra-driver-3.15.1
```
