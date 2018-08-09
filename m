From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.15 -> 0.4.17
Date: Thu, 09 Aug 2018 06:42:51 +0000
Message-ID: <44696.c411654065@nixpkgs.nixlore.dev>
In-Reply-To: <44696@nixpkgs.nixlore.dev>
References: <44696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44696#issuecomment-411654065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44696&attempt_id=f3e870fb-c827-4171-a8c9-4dc9f8a8d9ea)

Attempted: ipfs

Partial log (click to expand)
```
shrinking /nix/store/ysmjxk9ghi52pn4sb62jnmlb8dw21814-ipfs-0.4.17-bin/bin/seccat
shrinking /nix/store/ysmjxk9ghi52pn4sb62jnmlb8dw21814-ipfs-0.4.17-bin/bin/api-startup
shrinking /nix/store/ysmjxk9ghi52pn4sb62jnmlb8dw21814-ipfs-0.4.17-bin/bin/offline_add
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ysmjxk9ghi52pn4sb62jnmlb8dw21814-ipfs-0.4.17-bin/bin
patching script interpreter paths in /nix/store/ysmjxk9ghi52pn4sb62jnmlb8dw21814-ipfs-0.4.17-bin
checking for references to /build in /nix/store/ysmjxk9ghi52pn4sb62jnmlb8dw21814-ipfs-0.4.17-bin...
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
```
