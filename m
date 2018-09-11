From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Tue, 11 Sep 2018 14:59:24 +0000
Message-ID: <46524.c420304971@nixpkgs.nixlore.dev>
In-Reply-To: <46524@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#issuecomment-420304971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46524&attempt_id=3ceed613-ecba-440e-93a4-9f682e2f9fec)

Attempted: ldns, nodejs-10_x, tor

Partial log (click to expand)
```
Operating system: x86_64-whatever-linux2
./config: eval: line 1: /usr/bin/env: not found
building
build flags: -j2 -l2 SHELL=/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash MANDIR=\$\(man\)/share/man
make: *** No targets specified and no makefile found.  Stop.
builder for '/nix/store/r4da46wj7zk26vwwwfnc4gvp0n9axbx3-openssl-1.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/pqx6x1asb5qp6if2nipny8nmd0jlxdid-ldns-1.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3h5q2czc35bzyvnri5m9zybcq5j4kdpx-nodejs-10.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gzr81b0xzrvmmsdq8lsgvdv7zjq39ibk-tor-0.3.4.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3h5q2czc35bzyvnri5m9zybcq5j4kdpx-nodejs-10.9.0.drv', '/nix/store/gzr81b0xzrvmmsdq8lsgvdv7zjq39ibk-tor-0.3.4.8.drv', '/nix/store/pqx6x1asb5qp6if2nipny8nmd0jlxdid-ldns-1.7.0.drv' failed
```
