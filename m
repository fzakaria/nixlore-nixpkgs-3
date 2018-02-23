From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-zj-58: init at 2018-02-22
Date: Fri, 23 Feb 2018 16:01:27 +0000
Message-ID: <35401.c368051772@nixpkgs.nixlore.dev>
In-Reply-To: <35401@nixpkgs.nixlore.dev>
References: <35401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35401#issuecomment-368051772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35401&attempt_id=91333ca2-7914-475d-bd23-b1d28761197a)

Partial log (click to expand)
```
gcc  -o rastertozj rastertozj.o -lcupsimage -lcups
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1p275qj51xr5w8vk0isr9d7gbj62pd5z-cups-zj-58-2018-02-22
shrinking /nix/store/1p275qj51xr5w8vk0isr9d7gbj62pd5z-cups-zj-58-2018-02-22/lib/cups/filter/rastertozj
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1p275qj51xr5w8vk0isr9d7gbj62pd5z-cups-zj-58-2018-02-22/lib
patching script interpreter paths in /nix/store/1p275qj51xr5w8vk0isr9d7gbj62pd5z-cups-zj-58-2018-02-22
checking for references to /build in /nix/store/1p275qj51xr5w8vk0isr9d7gbj62pd5z-cups-zj-58-2018-02-22...
/nix/store/1p275qj51xr5w8vk0isr9d7gbj62pd5z-cups-zj-58-2018-02-22
```
