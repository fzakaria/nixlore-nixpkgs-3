From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-zj-58: init at 2018-02-22
Date: Fri, 23 Feb 2018 17:20:47 +0000
Message-ID: <35401.c368077126@nixpkgs.nixlore.dev>
In-Reply-To: <35401@nixpkgs.nixlore.dev>
References: <35401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35401#issuecomment-368077126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35401&attempt_id=a0ca7aeb-5a44-4b6f-8e78-9861dda9a194)

Partial log (click to expand)
```
gcc  -o rastertozj rastertozj.o -lcupsimage -lcups
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/97xzqh031fkzz5gnpxxmfwgfvf11ply9-cups-zj-58-2018-02-22
shrinking /nix/store/97xzqh031fkzz5gnpxxmfwgfvf11ply9-cups-zj-58-2018-02-22/lib/cups/filter/rastertozj
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/97xzqh031fkzz5gnpxxmfwgfvf11ply9-cups-zj-58-2018-02-22/lib
patching script interpreter paths in /nix/store/97xzqh031fkzz5gnpxxmfwgfvf11ply9-cups-zj-58-2018-02-22
checking for references to /build in /nix/store/97xzqh031fkzz5gnpxxmfwgfvf11ply9-cups-zj-58-2018-02-22...
/nix/store/97xzqh031fkzz5gnpxxmfwgfvf11ply9-cups-zj-58-2018-02-22
```
