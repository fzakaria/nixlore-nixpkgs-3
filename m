From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Mon, 23 Apr 2018 15:53:57 +0000
Message-ID: <26508.c383626029@nixpkgs.nixlore.dev>
In-Reply-To: <26508@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#issuecomment-383626029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26508&attempt_id=3dcf5295-647d-4109-a3bc-633ec50189f9)

Attempted: altcoins.peercoin

Partial log (click to expand)
```
        ar -q [-cTLsv] archive file ...
        ar -r [-cuTLsv] archive file ...
        ar -r [-abciuTLsv] position archive file ...
        ar -t [-TLsv] archive [file ...]
        ar -x [-ouTLsv] archive [file ...]
make[1]: *** [Makefile:101: libleveldb.a] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-peercoin-0.6.2ppc.drv-0/source/src/leveldb'
make: *** [Makefile:466: /private/tmp/nix-build-peercoin-0.6.2ppc.drv-0/source/src/leveldb/libleveldb.a] Error 2
builder for '/nix/store/av2aq2v8y17q5n4mkm1kx9s67mighnja-peercoin-0.6.2ppc.drv' failed with exit code 2
error: build of '/nix/store/av2aq2v8y17q5n4mkm1kx9s67mighnja-peercoin-0.6.2ppc.drv' failed
```
