From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-protocol: 3.4.0 -> 3.5.0
Date: Sat, 17 Mar 2018 04:11:50 +0000
Message-ID: <37212.c373892813@nixpkgs.nixlore.dev>
In-Reply-To: <37212@nixpkgs.nixlore.dev>
References: <37212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37212#issuecomment-373892813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37212&attempt_id=29e7aa21-6fe6-4161-a272-f3461a473bdb)

Attempted: libbitcoin-protocol

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/fkwjiz4p1k6ilbc87wngrc9pr83ng6vs-libbitcoin-protocol-3.5.0/include/bitcoin/protocol/zmq'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 include/bitcoin/protocol/zmq/authenticator.hpp include/bitcoin/protocol/zmq/certificate.hpp include/bitcoin/protocol/zmq/context.hpp include/bitcoin/protocol/zmq/frame.hpp include/bitcoin/protocol/zmq/identifiers.hpp include/bitcoin/protocol/zmq/message.hpp include/bitcoin/protocol/zmq/poller.hpp include/bitcoin/protocol/zmq/socket.hpp include/bitcoin/protocol/zmq/worker.hpp include/bitcoin/protocol/zmq/zeromq.hpp '/nix/store/fkwjiz4p1k6ilbc87wngrc9pr83ng6vs-libbitcoin-protocol-3.5.0/include/bitcoin/protocol/zmq'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/fkwjiz4p1k6ilbc87wngrc9pr83ng6vs-libbitcoin-protocol-3.5.0/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 libbitcoin-protocol.pc '/nix/store/fkwjiz4p1k6ilbc87wngrc9pr83ng6vs-libbitcoin-protocol-3.5.0/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-libbitcoin-protocol-3.5.0.drv-0/source'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkwjiz4p1k6ilbc87wngrc9pr83ng6vs-libbitcoin-protocol-3.5.0/lib
patching script interpreter paths in /nix/store/fkwjiz4p1k6ilbc87wngrc9pr83ng6vs-libbitcoin-protocol-3.5.0
/nix/store/fkwjiz4p1k6ilbc87wngrc9pr83ng6vs-libbitcoin-protocol-3.5.0
```
