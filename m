From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librealsense: 2.13.0 -> 2.14.1
Date: Wed, 08 Aug 2018 21:11:18 +0000
Message-ID: <44755.c411553680@nixpkgs.nixlore.dev>
In-Reply-To: <44755@nixpkgs.nixlore.dev>
References: <44755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44755#issuecomment-411553680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44755&attempt_id=45d63ba4-13c7-48e0-8a69-3adf7429feae)

Attempted: librealsense

Partial log (click to expand)
```
ldconfig: Can't create temporary cache file /nix/store/v7hg431d55q30gy7hqlpiji3jnvi8gs3-glibc-2.27/etc/ld.so.cache~: Permission denied
-- Installing: /nix/store/r11dzm9vyh8hnvg9gxwp61azh0gfzh5m-librealsense-2.14.1/lib/librealsense-file.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r11dzm9vyh8hnvg9gxwp61azh0gfzh5m-librealsense-2.14.1
shrinking /nix/store/r11dzm9vyh8hnvg9gxwp61azh0gfzh5m-librealsense-2.14.1/lib/librealsense2.so.2.14.1
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r11dzm9vyh8hnvg9gxwp61azh0gfzh5m-librealsense-2.14.1/lib
patching script interpreter paths in /nix/store/r11dzm9vyh8hnvg9gxwp61azh0gfzh5m-librealsense-2.14.1
checking for references to /build in /nix/store/r11dzm9vyh8hnvg9gxwp61azh0gfzh5m-librealsense-2.14.1...
/nix/store/r11dzm9vyh8hnvg9gxwp61azh0gfzh5m-librealsense-2.14.1
```
