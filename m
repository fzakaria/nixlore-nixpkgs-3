From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: 0.8 -> 0.8.2
Date: Wed, 28 Feb 2018 07:51:34 +0000
Message-ID: <35921.c369150673@nixpkgs.nixlore.dev>
In-Reply-To: <35921@nixpkgs.nixlore.dev>
References: <35921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35921#issuecomment-369150673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35921&attempt_id=d15a505c-71da-4c4e-9975-7d905eeb2ec5)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vj4pf8mlk84majyrqikscz24bh417lxi-nftables-0.8.2
shrinking /nix/store/vj4pf8mlk84majyrqikscz24bh417lxi-nftables-0.8.2/sbin/nft
gzipping man pages under /nix/store/vj4pf8mlk84majyrqikscz24bh417lxi-nftables-0.8.2/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vj4pf8mlk84majyrqikscz24bh417lxi-nftables-0.8.2/sbin
patching script interpreter paths in /nix/store/vj4pf8mlk84majyrqikscz24bh417lxi-nftables-0.8.2
checking for references to /build in /nix/store/vj4pf8mlk84majyrqikscz24bh417lxi-nftables-0.8.2...
moving /nix/store/vj4pf8mlk84majyrqikscz24bh417lxi-nftables-0.8.2/sbin/* to /nix/store/vj4pf8mlk84majyrqikscz24bh417lxi-nftables-0.8.2/bin
/nix/store/vj4pf8mlk84majyrqikscz24bh417lxi-nftables-0.8.2
```
