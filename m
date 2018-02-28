From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: 0.8 -> 0.8.2
Date: Wed, 28 Feb 2018 02:19:49 +0000
Message-ID: <35921.c369098230@nixpkgs.nixlore.dev>
In-Reply-To: <35921@nixpkgs.nixlore.dev>
References: <35921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35921#issuecomment-369098230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35921&attempt_id=360d2a9c-4c78-46a0-874c-040bdd211285)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ahcr1zyg4sp38rwch6vvvziwm9afj2ja-nftables-0.8.2
shrinking /nix/store/ahcr1zyg4sp38rwch6vvvziwm9afj2ja-nftables-0.8.2/sbin/nft
gzipping man pages under /nix/store/ahcr1zyg4sp38rwch6vvvziwm9afj2ja-nftables-0.8.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahcr1zyg4sp38rwch6vvvziwm9afj2ja-nftables-0.8.2/sbin 
patching script interpreter paths in /nix/store/ahcr1zyg4sp38rwch6vvvziwm9afj2ja-nftables-0.8.2
checking for references to /tmp/nix-build-nftables-0.8.2.drv-0 in /nix/store/ahcr1zyg4sp38rwch6vvvziwm9afj2ja-nftables-0.8.2...
moving /nix/store/ahcr1zyg4sp38rwch6vvvziwm9afj2ja-nftables-0.8.2/sbin/* to /nix/store/ahcr1zyg4sp38rwch6vvvziwm9afj2ja-nftables-0.8.2/bin
/nix/store/ahcr1zyg4sp38rwch6vvvziwm9afj2ja-nftables-0.8.2
```
