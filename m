From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cassandra-driver: 3.6.0 -> 3.15.1
Date: Tue, 30 Oct 2018 16:02:18 +0000
Message-ID: <49018.c434361755@nixpkgs.nixlore.dev>
In-Reply-To: <49018@nixpkgs.nixlore.dev>
References: <49018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49018#issuecomment-434361755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49018&attempt_id=87393fb1-66a6-4cfa-99d8-3f71b46ba481)

Attempted: python27Packages.cassandra-driver

Partial log (click to expand)
```
shrinking /nix/store/6273ksy63x735bfq4cmsl6i59i9719yz-python2.7-cassandra-driver-3.15.1/lib/python2.7/site-packages/cassandra/pool.so
shrinking /nix/store/6273ksy63x735bfq4cmsl6i59i9719yz-python2.7-cassandra-driver-3.15.1/lib/python2.7/site-packages/cassandra/protocol.so
shrinking /nix/store/6273ksy63x735bfq4cmsl6i59i9719yz-python2.7-cassandra-driver-3.15.1/lib/python2.7/site-packages/cassandra/query.so
shrinking /nix/store/6273ksy63x735bfq4cmsl6i59i9719yz-python2.7-cassandra-driver-3.15.1/lib/python2.7/site-packages/cassandra/row_parser.so
shrinking /nix/store/6273ksy63x735bfq4cmsl6i59i9719yz-python2.7-cassandra-driver-3.15.1/lib/python2.7/site-packages/cassandra/util.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6273ksy63x735bfq4cmsl6i59i9719yz-python2.7-cassandra-driver-3.15.1/lib
patching script interpreter paths in /nix/store/6273ksy63x735bfq4cmsl6i59i9719yz-python2.7-cassandra-driver-3.15.1
checking for references to /build in /nix/store/6273ksy63x735bfq4cmsl6i59i9719yz-python2.7-cassandra-driver-3.15.1...
/nix/store/6273ksy63x735bfq4cmsl6i59i9719yz-python2.7-cassandra-driver-3.15.1
```
