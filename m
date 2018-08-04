From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build and install macOS App Bundle
Date: Sat, 04 Aug 2018 03:40:30 +0000
Message-ID: <43612.c410420359@nixpkgs.nixlore.dev>
In-Reply-To: <43612@nixpkgs.nixlore.dev>
References: <43612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43612#issuecomment-410420359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43612&attempt_id=fe6c065a-acc4-40d7-b450-eed6f531f000)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qk2ganslj6gy1b6m21slm8i2b0gk72n0-mpv-0.29.0
shrinking /nix/store/qk2ganslj6gy1b6m21slm8i2b0gk72n0-mpv-0.29.0/bin/.mpv-wrapped
shrinking /nix/store/qk2ganslj6gy1b6m21slm8i2b0gk72n0-mpv-0.29.0/lib/libmpv.so.1.101.0
gzipping man pages under /nix/store/qk2ganslj6gy1b6m21slm8i2b0gk72n0-mpv-0.29.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qk2ganslj6gy1b6m21slm8i2b0gk72n0-mpv-0.29.0/lib  /nix/store/qk2ganslj6gy1b6m21slm8i2b0gk72n0-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/qk2ganslj6gy1b6m21slm8i2b0gk72n0-mpv-0.29.0
checking for references to /build in /nix/store/qk2ganslj6gy1b6m21slm8i2b0gk72n0-mpv-0.29.0...
/nix/store/qk2ganslj6gy1b6m21slm8i2b0gk72n0-mpv-0.29.0
```
