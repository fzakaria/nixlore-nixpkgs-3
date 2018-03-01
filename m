From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Thu, 01 Mar 2018 17:32:00 +0000
Message-ID: <36121.c369667754@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369667754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36121&attempt_id=cfeea1d9-ee58-43c6-bc42-8e25094f4176)

Partial log (click to expand)
```
  CXX      libbitcoin_server_a-net.o
  CXX      libbitcoin_server_a-net_processing.o
  CXX      libbitcoin_server_a-noui.o
  CXX      policy/libbitcoin_server_a-fees.o
  CXX      policy/libbitcoin_server_a-policy.o
  CXX      policy/libbitcoin_server_a-rbf.o
  CXX      libbitcoin_server_a-pow.o
  CXX      libbitcoin_server_a-rest.o
building of '/nix/store/92k2yrv1rb32r4yjhya8ndgdlybwmf36-bitcoin-0.16.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/92k2yrv1rb32r4yjhya8ndgdlybwmf36-bitcoin-0.16.0.drv' failed
```
