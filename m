From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.batteries: 2.8.0 -> 2.9.0
Date: Wed, 12 Sep 2018 06:16:51 +0000
Message-ID: <46532.c420525236@nixpkgs.nixlore.dev>
In-Reply-To: <46532@nixpkgs.nixlore.dev>
References: <46532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46532#issuecomment-420525236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46532&attempt_id=c9772462-4c75-4c9b-9025-4be63c55ba00)

Attempted: fstar, satysfi

Partial log (click to expand)
```

src/batBool.ml:111:  of_float (1. /. 0.) = false
///////////////////////////////////////////////////////////////////////////////
Ran: 1759 tests in: 36.71 seconds.
FAILURE
make: *** [Makefile:217: qtest-byte] Error 1
builder for '/nix/store/vc5kbzmin6m35gsfk44gw5if7i7scnx0-ocaml4.06.1-batteries-2.9.0.drv' failed with exit code 2
cannot build derivation '/nix/store/n95j4mr46fm6vb6zfsws4y67y1jixnr4-fstar-0.9.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rr6aa2b68ydilfjmd4wq4jq9zdxfzhvr-satysfi-2018-03-07.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n95j4mr46fm6vb6zfsws4y67y1jixnr4-fstar-0.9.6.0.drv', '/nix/store/rr6aa2b68ydilfjmd4wq4jq9zdxfzhvr-satysfi-2018-03-07.drv' failed
```
