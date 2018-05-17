From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeyboard-config: enable xkb rules symlink
Date: Thu, 17 May 2018 02:15:05 +0000
Message-ID: <40625.c389722636@nixpkgs.nixlore.dev>
In-Reply-To: <40625@nixpkgs.nixlore.dev>
References: <40625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40625#issuecomment-389722636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40625&attempt_id=a031c7ec-b3ad-48ae-87b1-767f07592202)

Attempted: xkeyboard_config

Partial log (click to expand)
```
 /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c -m 644 xkeyboard-config.pc '/nix/store/203hgar6qvii3fhxk8bh8bwsqnhlxyp2-xkeyboard-config-2.22/share/pkgconfig'
make[2]: Leaving directory '/build/xkeyboard-config-2.22'
make[1]: Leaving directory '/build/xkeyboard-config-2.22'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/203hgar6qvii3fhxk8bh8bwsqnhlxyp2-xkeyboard-config-2.22
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/203hgar6qvii3fhxk8bh8bwsqnhlxyp2-xkeyboard-config-2.22/lib
patching script interpreter paths in /nix/store/203hgar6qvii3fhxk8bh8bwsqnhlxyp2-xkeyboard-config-2.22
checking for references to /build in /nix/store/203hgar6qvii3fhxk8bh8bwsqnhlxyp2-xkeyboard-config-2.22...
```
