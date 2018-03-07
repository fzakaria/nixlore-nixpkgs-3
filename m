From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyrd: fix build
Date: Wed, 07 Mar 2018 17:49:23 +0000
Message-ID: <36433.c371223128@nixpkgs.nixlore.dev>
In-Reply-To: <36433@nixpkgs.nixlore.dev>
References: <36433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36433#issuecomment-371223128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36433&attempt_id=1eb9a04c-0f8f-45d6-bbb4-0a21bcf827f5)

Partial log (click to expand)
```
mv //nix/store/0727pl5zvbdpix7wwpy6vk4kgm31lzs9-wyrd-1.4.6/bin/wyrd.opt //nix/store/0727pl5zvbdpix7wwpy6vk4kgm31lzs9-wyrd-1.4.6/bin/wyrd
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0727pl5zvbdpix7wwpy6vk4kgm31lzs9-wyrd-1.4.6
shrinking /nix/store/0727pl5zvbdpix7wwpy6vk4kgm31lzs9-wyrd-1.4.6/bin/wyrd
gzipping man pages under /nix/store/0727pl5zvbdpix7wwpy6vk4kgm31lzs9-wyrd-1.4.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0727pl5zvbdpix7wwpy6vk4kgm31lzs9-wyrd-1.4.6/bin 
patching script interpreter paths in /nix/store/0727pl5zvbdpix7wwpy6vk4kgm31lzs9-wyrd-1.4.6
checking for references to /tmp/nix-build-wyrd-1.4.6.drv-0 in /nix/store/0727pl5zvbdpix7wwpy6vk4kgm31lzs9-wyrd-1.4.6...
/nix/store/0727pl5zvbdpix7wwpy6vk4kgm31lzs9-wyrd-1.4.6
```
