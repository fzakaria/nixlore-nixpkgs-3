From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-explorer: 3.4.0 -> 3.5.0
Date: Sat, 17 Mar 2018 03:57:10 +0000
Message-ID: <37210.c373892186@nixpkgs.nixlore.dev>
In-Reply-To: <37210@nixpkgs.nixlore.dev>
References: <37210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37210#issuecomment-373892186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37210&attempt_id=8afa565a-f9c1-4050-aaef-e1dcfd244370)

Attempted: libbitcoin-explorer

Partial log (click to expand)
```
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.
make: *** [Makefile:2963: src/commands/libbitcoin_explorer_la-fetch-utxo.lo] Error 1
g++: internal compiler error: Killed (program cc1plus)
Please submit a full bug report,
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.
make: *** [Makefile:2907: src/commands/libbitcoin_explorer_la-fetch-balance.lo] Error 1
builder for '/nix/store/j62vbzxjb87s8wbq129l76sydm18np8a-libbitcoin-explorer-3.5.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/j62vbzxjb87s8wbq129l76sydm18np8a-libbitcoin-explorer-3.5.0.drv' failed
```
