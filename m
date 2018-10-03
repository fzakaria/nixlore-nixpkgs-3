From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 16.0 -> 16.1
Date: Wed, 03 Oct 2018 02:39:43 +0000
Message-ID: <47667.c426493710@nixpkgs.nixlore.dev>
In-Reply-To: <47667@nixpkgs.nixlore.dev>
References: <47667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47667#issuecomment-426493710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47667&attempt_id=1df951d2-1503-4285-bf95-53a314df8dee)

Attempted: nano-wallet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y996y50kkxgz6q8hipmjsqw1232cjq2d-nano-wallet-16.1
shrinking /nix/store/y996y50kkxgz6q8hipmjsqw1232cjq2d-nano-wallet-16.1/bin/nano_wallet
shrinking /nix/store/y996y50kkxgz6q8hipmjsqw1232cjq2d-nano-wallet-16.1/bin/rai_node
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y996y50kkxgz6q8hipmjsqw1232cjq2d-nano-wallet-16.1/lib  /nix/store/y996y50kkxgz6q8hipmjsqw1232cjq2d-nano-wallet-16.1/bin
patching script interpreter paths in /nix/store/y996y50kkxgz6q8hipmjsqw1232cjq2d-nano-wallet-16.1
checking for references to /build in /nix/store/y996y50kkxgz6q8hipmjsqw1232cjq2d-nano-wallet-16.1...
postPatchMkspecs
/nix/store/y996y50kkxgz6q8hipmjsqw1232cjq2d-nano-wallet-16.1
```
