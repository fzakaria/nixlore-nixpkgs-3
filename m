From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-classic: 1.3.6 -> 1.3.8
Date: Thu, 08 Mar 2018 22:58:29 +0000
Message-ID: <36560.c371654113@nixpkgs.nixlore.dev>
In-Reply-To: <36560@nixpkgs.nixlore.dev>
References: <36560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36560#issuecomment-371654113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36560&attempt_id=04eef71d-1bd4-42a0-a908-0d389291f6fb)

Partial log (click to expand)
```
shrinking /nix/store/kp04i42cvgh03w6qzb9ydfv2462j5422-bitcoin-classic-1.3.8/bin/bitcoind
shrinking /nix/store/kp04i42cvgh03w6qzb9ydfv2462j5422-bitcoin-classic-1.3.8/bin/bitcoin-cli
shrinking /nix/store/kp04i42cvgh03w6qzb9ydfv2462j5422-bitcoin-classic-1.3.8/bin/bitcoin-qt
shrinking /nix/store/kp04i42cvgh03w6qzb9ydfv2462j5422-bitcoin-classic-1.3.8/bin/test_bitcoin
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kp04i42cvgh03w6qzb9ydfv2462j5422-bitcoin-classic-1.3.8/bin 
patching script interpreter paths in /nix/store/kp04i42cvgh03w6qzb9ydfv2462j5422-bitcoin-classic-1.3.8
checking for references to /tmp/nix-build-bitcoin-classic-1.3.8.drv-0 in /nix/store/kp04i42cvgh03w6qzb9ydfv2462j5422-bitcoin-classic-1.3.8...
postPatchMkspecs
/nix/store/kp04i42cvgh03w6qzb9ydfv2462j5422-bitcoin-classic-1.3.8
```
