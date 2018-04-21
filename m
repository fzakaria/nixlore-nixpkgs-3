From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm-tools: init at github master
Date: Sat, 21 Apr 2018 20:53:53 +0000
Message-ID: <25768.c383329168@nixpkgs.nixlore.dev>
In-Reply-To: <25768@nixpkgs.nixlore.dev>
References: <25768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25768#issuecomment-383329168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.25768&attempt_id=c9efc295-a093-4627-a352-636bc1da11c2)

Attempted: ecm-tools

Partial log (click to expand)
```
install -m 755 bin2ecm /nix/store/w05rn9jhkyrhp6iqm8k89fy0r2vjc46v-ecm-tools/bin/
ln -s bin2ecm /nix/store/w05rn9jhkyrhp6iqm8k89fy0r2vjc46v-ecm-tools/bin/ecm2bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w05rn9jhkyrhp6iqm8k89fy0r2vjc46v-ecm-tools
shrinking /nix/store/w05rn9jhkyrhp6iqm8k89fy0r2vjc46v-ecm-tools/bin/bin2ecm
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w05rn9jhkyrhp6iqm8k89fy0r2vjc46v-ecm-tools/bin
patching script interpreter paths in /nix/store/w05rn9jhkyrhp6iqm8k89fy0r2vjc46v-ecm-tools
checking for references to /build in /nix/store/w05rn9jhkyrhp6iqm8k89fy0r2vjc46v-ecm-tools...
/nix/store/w05rn9jhkyrhp6iqm8k89fy0r2vjc46v-ecm-tools
```
