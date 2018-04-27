From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] parity: 1.9.5 -> 1.9.7; parity-beta: 1.10.0 -> 1.10.2
Date: Fri, 27 Apr 2018 13:15:30 +0000
Message-ID: <39111.c384966572@nixpkgs.nixlore.dev>
In-Reply-To: <39111@nixpkgs.nixlore.dev>
References: <39111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39111#issuecomment-384966572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39111&attempt_id=66647a80-8f6c-4cf2-afbf-7fd5d7e4a48f)

Attempted: parity, parity-beta

Partial log (click to expand)
```
   Compiling node-filter v1.9.0 (file:///build/source/ethcore/node_filter)
   Compiling ethsync v1.9.0 (file:///build/source/sync)
   Compiling parity-updater v1.9.0 (file:///build/source/updater)
   Compiling parity-rpc v1.9.0 (file:///build/source/rpc)
   Compiling parity-rpc-client v1.4.0 (file:///build/source/rpc_client)
   Compiling rpc-cli v1.4.0 (file:///build/source/rpc_cli)
   Compiling parity v1.10.2 (file:///build/source)
building of '/nix/store/i19aqi8xdmchg306zvbvxvab9gk3shxh-parity-1.9.7.drv' timed out after 3600 seconds
building of '/nix/store/z2hln9863agmmjqrfn2ha8klfccpkp8w-parity-1.10.2.drv' timed out after 3600 seconds
error: build of '/nix/store/i19aqi8xdmchg306zvbvxvab9gk3shxh-parity-1.9.7.drv', '/nix/store/z2hln9863agmmjqrfn2ha8klfccpkp8w-parity-1.10.2.drv' failed
```
