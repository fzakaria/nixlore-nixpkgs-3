From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: 2.2 -> 2.7
Date: Sun, 07 Oct 2018 22:37:34 +0000
Message-ID: <48024.c427693176@nixpkgs.nixlore.dev>
In-Reply-To: <48024@nixpkgs.nixlore.dev>
References: <48024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48024#issuecomment-427693176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48024&attempt_id=3830cb22-dda9-4d9e-b44d-ab8c4ea8b896)

Attempted: nsjail

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/614i2ffhcfdaxb3g84q94kbjin8nwkix-nsjail-2.7
shrinking /nix/store/614i2ffhcfdaxb3g84q94kbjin8nwkix-nsjail-2.7/bin/nsjail
gzipping man pages under /nix/store/614i2ffhcfdaxb3g84q94kbjin8nwkix-nsjail-2.7/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/614i2ffhcfdaxb3g84q94kbjin8nwkix-nsjail-2.7/bin
patching script interpreter paths in /nix/store/614i2ffhcfdaxb3g84q94kbjin8nwkix-nsjail-2.7
checking for references to /build in /nix/store/614i2ffhcfdaxb3g84q94kbjin8nwkix-nsjail-2.7...
/nix/store/614i2ffhcfdaxb3g84q94kbjin8nwkix-nsjail-2.7
```
