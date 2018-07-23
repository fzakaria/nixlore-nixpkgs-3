From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Mon, 23 Jul 2018 21:20:33 +0000
Message-ID: <43992.c407204980@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-407204980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43992&attempt_id=78d1f770-fb54-45fe-b583-1eef3c1285f1)

Attempted: gnome3.gdm, gnome3.gnome-session, gnome3.gpaste

Partial log (click to expand)
```
checking for references to /build in /nix/store/ypphf619vmn6z5p67vriczj2na7blsy1-pipewire-0.1.9-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2hb889kzpcyk6f3d6bf3w6dy12whbdvg-pipewire-0.1.9-doc
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2hb889kzpcyk6f3d6bf3w6dy12whbdvg-pipewire-0.1.9-doc
checking for references to /build in /nix/store/2hb889kzpcyk6f3d6bf3w6dy12whbdvg-pipewire-0.1.9-doc...
cannot build derivation '/nix/store/4wc99hxdlbh9ylngad9ass3wks2c99nc-mutter-3.28.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2d6yjkl45w8cn0b83zhjjapy58ydxh0m-gnome-shell-3.28.2.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/1y93zl13zqz9jipb8b35i6ypaqy05nwx-gpaste-3.28.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pw75dadrx3licq6n5p813fng7z2y32v3-gnome-session-3.28.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/1y93zl13zqz9jipb8b35i6ypaqy05nwx-gpaste-3.28.2.drv', '/nix/store/7myq2453dx5zmyjgf7nkp2zrf3n2m4sy-gdm-3.28.2.drv', '/nix/store/pw75dadrx3licq6n5p813fng7z2y32v3-gnome-session-3.28.1.drv' failed
```
