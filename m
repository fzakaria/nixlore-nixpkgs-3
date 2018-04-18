From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] parity: 1.9.5 -> 1.9.7; parity-beta: 1.10.0 -> 1.10.2
Date: Wed, 18 Apr 2018 15:27:14 +0000
Message-ID: <39111.c382427236@nixpkgs.nixlore.dev>
In-Reply-To: <39111@nixpkgs.nixlore.dev>
References: <39111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39111#issuecomment-382427236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39111&attempt_id=5620c659-e3c3-4388-a200-4759cda4918d)

Attempted: parity, parity-beta

Partial log (click to expand)
```
   Compiling parity-ipfs-api v1.9.0 (file:///build/source/ipfs)
   Compiling ethsync v1.9.0 (file:///build/source/sync)
   Compiling parity-updater v1.9.0 (file:///build/source/updater)
   Compiling parity-rpc v1.9.0 (file:///build/source/rpc)
   Compiling parity-rpc-client v1.4.0 (file:///build/source/rpc_client)
   Compiling rpc-cli v1.4.0 (file:///build/source/rpc_cli)
   Compiling parity v1.10.1 (file:///build/source)
building of '/nix/store/1p8kxdcp6yxi19qcrpcrwssv1b4x78xh-parity-1.9.6.drv' timed out after 3600 seconds
building of '/nix/store/8l19wydvr9a6ryv1084yi8jrix0zg2fn-parity-1.10.1.drv' timed out after 3600 seconds
error: build of '/nix/store/1p8kxdcp6yxi19qcrpcrwssv1b4x78xh-parity-1.9.6.drv', '/nix/store/8l19wydvr9a6ryv1084yi8jrix0zg2fn-parity-1.10.1.drv' failed
```
