From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Tue, 11 Sep 2018 15:00:16 +0000
Message-ID: <46524.c420305277@nixpkgs.nixlore.dev>
In-Reply-To: <46524@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#issuecomment-420305277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46524&attempt_id=5d8332d5-b8b4-48a3-9318-0ffdf0ca6ae5)

Attempted: ldns, nodejs-10_x, tor

Partial log (click to expand)
```
Operating system: aarch64-whatever-linux2
./config: eval: line 1: /usr/bin/env: not found
building
build flags: -j96 -l96 SHELL=/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash MANDIR=\$\(man\)/share/man
make: *** No targets specified and no makefile found.  Stop.
builder for '/nix/store/7cvf108rbgxkkd6bdzjwmy78f8vh96ck-openssl-1.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/kpn2xhwlm1kz547li1zmy5n407nd9hhm-ldns-1.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7kdb95yjkfkbf7axwdxf0xgywj54gp0q-nodejs-10.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/scpjwfzmyqjcdhky3w2xsalbq9ni3ksg-tor-0.3.4.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7kdb95yjkfkbf7axwdxf0xgywj54gp0q-nodejs-10.9.0.drv', '/nix/store/kpn2xhwlm1kz547li1zmy5n407nd9hhm-ldns-1.7.0.drv', '/nix/store/scpjwfzmyqjcdhky3w2xsalbq9ni3ksg-tor-0.3.4.8.drv' failed
```
