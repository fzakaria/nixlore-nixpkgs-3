From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 04:34:42 +0000
Message-ID: <51180.c442703348@nixpkgs.nixlore.dev>
In-Reply-To: <51180@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#issuecomment-442703348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51180&attempt_id=363077e8-d6ed-431a-ba06-a87c53e1b725)

Attempted: luaPackages.luasocket, xorg.libX11, xorg.libXv

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/298gzrygg5447zd424byihqg7cib9ckn-libXv-1.0.11-dev
checking for references to /build/ in /nix/store/298gzrygg5447zd424byihqg7cib9ckn-libXv-1.0.11-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/954djph2gcrawbh39nc8kikwkakh1zdr-libXv-1.0.11-devdoc
gzipping man pages under /nix/store/954djph2gcrawbh39nc8kikwkakh1zdr-libXv-1.0.11-devdoc/share/man/
strip is /nix/store/6yjvaipy9zffribmc4l13c7i8k19ama5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/954djph2gcrawbh39nc8kikwkakh1zdr-libXv-1.0.11-devdoc
checking for references to /build/ in /nix/store/954djph2gcrawbh39nc8kikwkakh1zdr-libXv-1.0.11-devdoc...
/nix/store/qszdyx8786yhs5r658kvar13xv2f9ljh-lua5.2-socket-3.0-rc1
/nix/store/cgq27p130fjaylgdb1gvz0ivvh4khmdg-libX11-1.6.7
/nix/store/cdmmxsdga8n1p7h6vdr78kzby2sfdmz0-libXv-1.0.11
```
