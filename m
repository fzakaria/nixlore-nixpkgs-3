From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Thu, 01 Mar 2018 15:56:27 +0000
Message-ID: <36121.c369637341@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369637341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36121&attempt_id=06f6c774-eb51-4c5d-9b24-faab6eaba0f3)

Partial log (click to expand)
```
  CXX      rpc/libbitcoin_util_a-util.o
  CXX      support/libbitcoin_util_a-cleanse.o
  CXX      libbitcoin_util_a-sync.o
  CXX      libbitcoin_util_a-threadinterrupt.o
  CXX      libbitcoin_util_a-util.o
  CXX      libbitcoin_util_a-utilmoneystr.o
  CXX      libbitcoin_util_a-utilstrencodings.o
  CXX      libbitcoin_util_a-utiltime.o
building of '/nix/store/fahgs13jyam3bbcmkgld52b5224g4sf9-bitcoind-0.16.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/fahgs13jyam3bbcmkgld52b5224g4sf9-bitcoind-0.16.0.drv' failed
```
