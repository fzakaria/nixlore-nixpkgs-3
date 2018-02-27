From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.6.23 -> 0.6.32
Date: Tue, 27 Feb 2018 06:09:02 +0000
Message-ID: <35805.c368758548@nixpkgs.nixlore.dev>
In-Reply-To: <35805@nixpkgs.nixlore.dev>
References: <35805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35805#issuecomment-368758548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35805&attempt_id=af8152fc-954a-42b4-95fe-b8445368e0b3)

Partial log (click to expand)
```
shrinking /nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32/lib64/libsolvext.so.0
shrinking /nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32/lib64/libsolv.so.0
gzipping man pages under /nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32/lib64  /nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32/bin
patching script interpreter paths in /nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32
/nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32/bin/repo2solv.sh: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32...
moving /nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32/lib64/* to /nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32/lib
/nix/store/0z7a751ra5d1fxhkavdk5r3pfglfa7xd-libsolv-0.6.32
```
