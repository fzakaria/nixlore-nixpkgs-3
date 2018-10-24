From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cassandra-driver: 3.6.0 -> 3.15.1
Date: Wed, 24 Oct 2018 14:45:26 +0000
Message-ID: <49018.c432687995@nixpkgs.nixlore.dev>
In-Reply-To: <49018@nixpkgs.nixlore.dev>
References: <49018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49018#issuecomment-432687995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49018&attempt_id=fab553d6-7f66-4072-835b-f12071d341ef)

Attempted: python36Packages.cassandra-driver

Partial log (click to expand)
```
shrinking /nix/store/c7141vqcpb77q3yc6mjahsb754k1wv28-python3.6-cassandra-driver-3.15.1/lib/python3.6/site-packages/cassandra/pool.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/c7141vqcpb77q3yc6mjahsb754k1wv28-python3.6-cassandra-driver-3.15.1/lib/python3.6/site-packages/cassandra/protocol.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/c7141vqcpb77q3yc6mjahsb754k1wv28-python3.6-cassandra-driver-3.15.1/lib/python3.6/site-packages/cassandra/query.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/c7141vqcpb77q3yc6mjahsb754k1wv28-python3.6-cassandra-driver-3.15.1/lib/python3.6/site-packages/cassandra/row_parser.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/c7141vqcpb77q3yc6mjahsb754k1wv28-python3.6-cassandra-driver-3.15.1/lib/python3.6/site-packages/cassandra/util.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7141vqcpb77q3yc6mjahsb754k1wv28-python3.6-cassandra-driver-3.15.1/lib
patching script interpreter paths in /nix/store/c7141vqcpb77q3yc6mjahsb754k1wv28-python3.6-cassandra-driver-3.15.1
checking for references to /build in /nix/store/c7141vqcpb77q3yc6mjahsb754k1wv28-python3.6-cassandra-driver-3.15.1...
/nix/store/c7141vqcpb77q3yc6mjahsb754k1wv28-python3.6-cassandra-driver-3.15.1
```
