From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xbacklight: 1.2.1 -> 1.2.2
Date: Wed, 21 Mar 2018 12:20:14 +0000
Message-ID: <37555.c374918275@nixpkgs.nixlore.dev>
In-Reply-To: <37555@nixpkgs.nixlore.dev>
References: <37555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37555#issuecomment-374918275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37555&attempt_id=c2f20c51-5189-4469-9a73-8c5585689bd3)

Attempted: xorg.xbacklight

Partial log (click to expand)
```
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lcbn0pig2hkn99sjvlzk6x9w8qrslk5v-xbacklight-1.2.2
shrinking /nix/store/lcbn0pig2hkn99sjvlzk6x9w8qrslk5v-xbacklight-1.2.2/bin/xbacklight
gzipping man pages under /nix/store/lcbn0pig2hkn99sjvlzk6x9w8qrslk5v-xbacklight-1.2.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lcbn0pig2hkn99sjvlzk6x9w8qrslk5v-xbacklight-1.2.2/bin
patching script interpreter paths in /nix/store/lcbn0pig2hkn99sjvlzk6x9w8qrslk5v-xbacklight-1.2.2
checking for references to /build in /nix/store/lcbn0pig2hkn99sjvlzk6x9w8qrslk5v-xbacklight-1.2.2...
/nix/store/lcbn0pig2hkn99sjvlzk6x9w8qrslk5v-xbacklight-1.2.2
```
