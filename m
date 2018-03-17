From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-explorer: 3.4.0 -> 3.5.0
Date: Sat, 17 Mar 2018 04:52:32 +0000
Message-ID: <37210.c373894461@nixpkgs.nixlore.dev>
In-Reply-To: <37210@nixpkgs.nixlore.dev>
References: <37210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37210#issuecomment-373894461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37210&attempt_id=6694532a-e3fa-4364-a63c-402e203395e0)

Attempted: libbitcoin-explorer

Partial log (click to expand)
```
  CXX      src/commands/libbitcoin_explorer_la-tx-decode.lo
  CXX      src/commands/libbitcoin_explorer_la-tx-encode.lo
  CXX      src/commands/libbitcoin_explorer_la-tx-sign.lo
  CXX      src/commands/libbitcoin_explorer_la-uri-decode.lo
  CXX      src/commands/libbitcoin_explorer_la-uri-encode.lo
  CXX      src/commands/libbitcoin_explorer_la-validate-tx.lo
  CXX      src/commands/libbitcoin_explorer_la-watch-address.lo
  CXX      src/commands/libbitcoin_explorer_la-watch-stealth.lo
building of '/nix/store/cq08smk3wcm92mv4gx2jy54lqnjsy8yf-libbitcoin-explorer-3.5.0.drv' timed out after 3600 seconds
error: build of '/nix/store/cq08smk3wcm92mv4gx2jy54lqnjsy8yf-libbitcoin-explorer-3.5.0.drv' failed
```
