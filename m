From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Wed, 28 Feb 2018 19:33:53 +0000
Message-ID: <36121.c369356237@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369356237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36121&attempt_id=7fe88014-2f59-4116-9904-80310b82e287)

Partial log (click to expand)
```
  CXX      libbitcoin_server_a-addrdb.o
  CXX      libbitcoin_server_a-addrman.o
  CXX      libbitcoin_server_a-bloom.o
  CXX      libbitcoin_server_a-blockencodings.o
  CXX      libbitcoin_server_a-chain.o
  CXX      libbitcoin_server_a-checkpoints.o
  CXX      consensus/libbitcoin_server_a-tx_verify.o
  CXX      libbitcoin_server_a-httprpc.o
building of '/nix/store/6ylmqf9qn4r1gzdi8lk4411qbn3vgjg4-bitcoin-0.16.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/6ylmqf9qn4r1gzdi8lk4411qbn3vgjg4-bitcoin-0.16.0.drv' failed
```
