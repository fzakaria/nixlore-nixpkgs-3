From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_import: 1.4 -> 1.5
Date: Tue, 11 Sep 2018 05:36:47 +0000
Message-ID: <46489.c420152626@nixpkgs.nixlore.dev>
In-Reply-To: <46489@nixpkgs.nixlore.dev>
References: <46489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46489#issuecomment-420152626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46489&attempt_id=ed9f0b9e-0e28-4060-b408-b77b8bd56f49)

Attempted: fstar, pyre

Partial log (click to expand)
```
Failure: >>src/batBool.ml:113

src/batBool.ml:113:  of_float (1. /. 0.) = false
///////////////////////////////////////////////////////////////////////////////
Ran: 1725 tests in: 35.85 seconds.
FAILURE
make: *** [Makefile:217: qtest-byte] Error 1
builder for '/nix/store/p7aa30i52ikrv9whm3yrwdvi8h2ga1wn-ocaml4.06.1-batteries-2.8.0.drv' failed with exit code 2
cannot build derivation '/nix/store/yxskwmifv8s43w30zls4l7kdhihg8dr2-fstar-0.9.6.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dp6csyzz95hqp4vca8ia9l9jxhwqqlwq-pyre-check-0.0.11.drv', '/nix/store/yxskwmifv8s43w30zls4l7kdhihg8dr2-fstar-0.9.6.0.drv' failed
```
