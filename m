From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 16.1 -> 16.2
Date: Fri, 12 Oct 2018 04:43:54 +0000
Message-ID: <48253.c429202625@nixpkgs.nixlore.dev>
In-Reply-To: <48253@nixpkgs.nixlore.dev>
References: <48253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48253#issuecomment-429202625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48253&attempt_id=167bd7db-b89f-4c65-90f5-ab2465df5978)

Attempted: nano-wallet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zjzxv2v3qbm5s591pw0daxmphib2nz07-nano-wallet-16.2
shrinking /nix/store/zjzxv2v3qbm5s591pw0daxmphib2nz07-nano-wallet-16.2/bin/rai_node
shrinking /nix/store/zjzxv2v3qbm5s591pw0daxmphib2nz07-nano-wallet-16.2/bin/nano_wallet
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zjzxv2v3qbm5s591pw0daxmphib2nz07-nano-wallet-16.2/lib  /nix/store/zjzxv2v3qbm5s591pw0daxmphib2nz07-nano-wallet-16.2/bin
patching script interpreter paths in /nix/store/zjzxv2v3qbm5s591pw0daxmphib2nz07-nano-wallet-16.2
checking for references to /build in /nix/store/zjzxv2v3qbm5s591pw0daxmphib2nz07-nano-wallet-16.2...
postPatchMkspecs
/nix/store/zjzxv2v3qbm5s591pw0daxmphib2nz07-nano-wallet-16.2
```
