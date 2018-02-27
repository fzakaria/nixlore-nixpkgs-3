From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrencode: 3.4.4 -> 4.0.0
Date: Tue, 27 Feb 2018 06:00:18 +0000
Message-ID: <35800.c368757169@nixpkgs.nixlore.dev>
In-Reply-To: <35800@nixpkgs.nixlore.dev>
References: <35800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35800#issuecomment-368757169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35800&attempt_id=5ca87b2b-3517-4301-bf57-66284fa97d6a)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ykcfjqp2vw2xny0apbswam16l5myn4pa-libqrencode-4.0.0
shrinking /nix/store/ykcfjqp2vw2xny0apbswam16l5myn4pa-libqrencode-4.0.0/bin/qrencode
shrinking /nix/store/ykcfjqp2vw2xny0apbswam16l5myn4pa-libqrencode-4.0.0/lib/libqrencode.so.4.0.0
gzipping man pages under /nix/store/ykcfjqp2vw2xny0apbswam16l5myn4pa-libqrencode-4.0.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ykcfjqp2vw2xny0apbswam16l5myn4pa-libqrencode-4.0.0/lib  /nix/store/ykcfjqp2vw2xny0apbswam16l5myn4pa-libqrencode-4.0.0/bin
patching script interpreter paths in /nix/store/ykcfjqp2vw2xny0apbswam16l5myn4pa-libqrencode-4.0.0
checking for references to /build in /nix/store/ykcfjqp2vw2xny0apbswam16l5myn4pa-libqrencode-4.0.0...
/nix/store/ykcfjqp2vw2xny0apbswam16l5myn4pa-libqrencode-4.0.0
```
