From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cassandra-driver: 3.6.0 -> 3.15.1
Date: Tue, 30 Oct 2018 16:04:36 +0000
Message-ID: <49018.c434362678@nixpkgs.nixlore.dev>
In-Reply-To: <49018@nixpkgs.nixlore.dev>
References: <49018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49018#issuecomment-434362678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49018&attempt_id=d0a0077e-e7ef-4a4c-b73b-d36c258248ec)

Attempted: python27Packages.cassandra-driver

Partial log (click to expand)
```
shrinking /nix/store/p9c44kndf3wb3z8zlaqk1wsjhxd7xrr1-python2.7-cassandra-driver-3.15.1/lib/python2.7/site-packages/cassandra/parsing.so
shrinking /nix/store/p9c44kndf3wb3z8zlaqk1wsjhxd7xrr1-python2.7-cassandra-driver-3.15.1/lib/python2.7/site-packages/cassandra/util.so
shrinking /nix/store/p9c44kndf3wb3z8zlaqk1wsjhxd7xrr1-python2.7-cassandra-driver-3.15.1/lib/python2.7/site-packages/cassandra/ioutils.so
shrinking /nix/store/p9c44kndf3wb3z8zlaqk1wsjhxd7xrr1-python2.7-cassandra-driver-3.15.1/lib/python2.7/site-packages/cassandra/bytesio.so
shrinking /nix/store/p9c44kndf3wb3z8zlaqk1wsjhxd7xrr1-python2.7-cassandra-driver-3.15.1/lib/python2.7/site-packages/cassandra/pool.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p9c44kndf3wb3z8zlaqk1wsjhxd7xrr1-python2.7-cassandra-driver-3.15.1/lib
patching script interpreter paths in /nix/store/p9c44kndf3wb3z8zlaqk1wsjhxd7xrr1-python2.7-cassandra-driver-3.15.1
checking for references to /build in /nix/store/p9c44kndf3wb3z8zlaqk1wsjhxd7xrr1-python2.7-cassandra-driver-3.15.1...
/nix/store/p9c44kndf3wb3z8zlaqk1wsjhxd7xrr1-python2.7-cassandra-driver-3.15.1
```
