From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 15.2 -> 16.0
Date: Sat, 15 Sep 2018 00:54:52 +0000
Message-ID: <46567.c421518641@nixpkgs.nixlore.dev>
In-Reply-To: <46567@nixpkgs.nixlore.dev>
References: <46567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46567#issuecomment-421518641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46567&attempt_id=b5cd81fc-cfc8-47aa-96e9-5a639d821923)

Attempted: nano-wallet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7bwg02x215p6f335sq0x8prbj6vg6048-nano-wallet-16.0
shrinking /nix/store/7bwg02x215p6f335sq0x8prbj6vg6048-nano-wallet-16.0/bin/rai_node
shrinking /nix/store/7bwg02x215p6f335sq0x8prbj6vg6048-nano-wallet-16.0/bin/nano_wallet
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7bwg02x215p6f335sq0x8prbj6vg6048-nano-wallet-16.0/lib  /nix/store/7bwg02x215p6f335sq0x8prbj6vg6048-nano-wallet-16.0/bin
patching script interpreter paths in /nix/store/7bwg02x215p6f335sq0x8prbj6vg6048-nano-wallet-16.0
checking for references to /build in /nix/store/7bwg02x215p6f335sq0x8prbj6vg6048-nano-wallet-16.0...
postPatchMkspecs
/nix/store/7bwg02x215p6f335sq0x8prbj6vg6048-nano-wallet-16.0
```
