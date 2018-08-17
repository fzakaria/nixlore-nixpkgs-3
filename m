From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: 3.6.1 -> 3.6.2
Date: Fri, 17 Aug 2018 03:35:50 +0000
Message-ID: <45175.c413748278@nixpkgs.nixlore.dev>
In-Reply-To: <45175@nixpkgs.nixlore.dev>
References: <45175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45175#issuecomment-413748278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45175&attempt_id=87c546ce-bd0d-4777-ba1a-3742567a2764)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2/sbin/setpci
shrinking /nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2/sbin/lspci
shrinking /nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2/lib/libpci.so.3.6.2
gzipping man pages under /nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2/lib  /nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2/sbin
patching script interpreter paths in /nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2
checking for references to /build in /nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2...
moving /nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2/sbin/* to /nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2/bin
/nix/store/42vkzjsbzmna3jgfpnhcyfl9lyaz2p3l-pciutils-3.6.2
```
