From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: 0.8.2 -> 0.8.3
Date: Mon, 12 Mar 2018 11:51:48 +0000
Message-ID: <36849.c372284259@nixpkgs.nixlore.dev>
In-Reply-To: <36849@nixpkgs.nixlore.dev>
References: <36849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36849#issuecomment-372284259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36849&attempt_id=1734f8da-2cdc-4463-8605-64fe074066f4)

Attempted: nftables

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wb1q4rysmw1brbkj73i1s86c8v9s8n1j-nftables-0.8.3
shrinking /nix/store/wb1q4rysmw1brbkj73i1s86c8v9s8n1j-nftables-0.8.3/sbin/nft
gzipping man pages under /nix/store/wb1q4rysmw1brbkj73i1s86c8v9s8n1j-nftables-0.8.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wb1q4rysmw1brbkj73i1s86c8v9s8n1j-nftables-0.8.3/sbin
patching script interpreter paths in /nix/store/wb1q4rysmw1brbkj73i1s86c8v9s8n1j-nftables-0.8.3
checking for references to /build in /nix/store/wb1q4rysmw1brbkj73i1s86c8v9s8n1j-nftables-0.8.3...
moving /nix/store/wb1q4rysmw1brbkj73i1s86c8v9s8n1j-nftables-0.8.3/sbin/* to /nix/store/wb1q4rysmw1brbkj73i1s86c8v9s8n1j-nftables-0.8.3/bin
/nix/store/wb1q4rysmw1brbkj73i1s86c8v9s8n1j-nftables-0.8.3
```
