From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parity: 1.10.8 -> 1.11.8; parity-beta: init at 2.0.1
Date: Thu, 02 Aug 2018 19:04:59 +0000
Message-ID: <44170.c410034567@nixpkgs.nixlore.dev>
In-Reply-To: <44170@nixpkgs.nixlore.dev>
References: <44170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44170#issuecomment-410034567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44170&attempt_id=f524bcdc-bbae-41f6-a20b-d0b7cd93dfac)

Attempted: parity, parity-beta

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p45xfcizygjbmnb5ji2g1bcjlpdig7q3-parity-2.0.1
shrinking /nix/store/p45xfcizygjbmnb5ji2g1bcjlpdig7q3-parity-2.0.1/bin/parity
shrinking /nix/store/p45xfcizygjbmnb5ji2g1bcjlpdig7q3-parity-2.0.1/bin/librlp_derive.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p45xfcizygjbmnb5ji2g1bcjlpdig7q3-parity-2.0.1/bin
patching script interpreter paths in /nix/store/p45xfcizygjbmnb5ji2g1bcjlpdig7q3-parity-2.0.1
checking for references to /build in /nix/store/p45xfcizygjbmnb5ji2g1bcjlpdig7q3-parity-2.0.1...
/nix/store/mrh7p111dglbh5n2gxas666g3wmixrj6-parity-1.11.8
/nix/store/p45xfcizygjbmnb5ji2g1bcjlpdig7q3-parity-2.0.1
```
