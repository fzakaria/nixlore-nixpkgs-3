From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Wed, 21 Mar 2018 00:18:16 +0000
Message-ID: <35513.c374800958@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-374800958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35513&attempt_id=13c15617-7436-4702-9048-7edf7ca988c2)

Attempted: deja-dup, epiphany, gnome3.gnome-shell, meson, systemd

Partial log (click to expand)
```
Removing empty /nix/store/zpadba9awkmkiqfj59vkv3p2ka6aar3l-gst-libav-1.12.3/share/ and (possibly) its parents
shrinking RPATHs of ELF executables and libraries in /nix/store/zpadba9awkmkiqfj59vkv3p2ka6aar3l-gst-libav-1.12.3
shrinking /nix/store/zpadba9awkmkiqfj59vkv3p2ka6aar3l-gst-libav-1.12.3/lib/gstreamer-1.0/libgstlibav.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpadba9awkmkiqfj59vkv3p2ka6aar3l-gst-libav-1.12.3/lib
patching script interpreter paths in /nix/store/zpadba9awkmkiqfj59vkv3p2ka6aar3l-gst-libav-1.12.3
checking for references to /build in /nix/store/zpadba9awkmkiqfj59vkv3p2ka6aar3l-gst-libav-1.12.3...
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
cannot build derivation '/nix/store/5xpq7lzns6rvy83a7xzpy1240r72716h-epiphany-3.26.6.drv': 10 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5xpq7lzns6rvy83a7xzpy1240r72716h-epiphany-3.26.6.drv', '/nix/store/l1mq6v1ppqbn64784p2l8n2x12kap6gb-gnome-shell-3.26.2.drv', '/nix/store/yqbxs32hz27sl6myzdd88fpm7q2q9cqa-deja-dup-36.3.drv' failed
```
