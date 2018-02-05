From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyxml-2: 4.0.1 -> 6.0.0
Date: Mon, 05 Feb 2018 13:12:50 +0000
Message-ID: <33950.c363080604@nixpkgs.nixlore.dev>
In-Reply-To: <33950@nixpkgs.nixlore.dev>
References: <33950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33950#issuecomment-363080604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33950&attempt_id=1dc7f681-84ef-4fa7-9e5c-97f56eaa4abd)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bbipr3mi0zlqnhpnxx6jdy7mwc0xsfjx-lgogdownloader-3.2
shrinking /nix/store/bbipr3mi0zlqnhpnxx6jdy7mwc0xsfjx-lgogdownloader-3.2/bin/lgogdownloader
gzipping man pages under /nix/store/bbipr3mi0zlqnhpnxx6jdy7mwc0xsfjx-lgogdownloader-3.2/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bbipr3mi0zlqnhpnxx6jdy7mwc0xsfjx-lgogdownloader-3.2/bin
patching script interpreter paths in /nix/store/bbipr3mi0zlqnhpnxx6jdy7mwc0xsfjx-lgogdownloader-3.2
checking for references to /build in /nix/store/bbipr3mi0zlqnhpnxx6jdy7mwc0xsfjx-lgogdownloader-3.2...
/nix/store/fii6q20536crggiqrdz919893bdnis2p-tinyxml-2.6.2
/nix/store/bbipr3mi0zlqnhpnxx6jdy7mwc0xsfjx-lgogdownloader-3.2
```
