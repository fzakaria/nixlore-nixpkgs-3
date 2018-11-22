From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce hardware/bladeRF module
Date: Thu, 22 Nov 2018 11:34:56 +0000
Message-ID: <47297.c441002841@nixpkgs.nixlore.dev>
In-Reply-To: <47297@nixpkgs.nixlore.dev>
References: <47297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47297#issuecomment-441002841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47297&attempt_id=c453a2d5-4563-4d43-adb6-d963fc7744e2)

Attempted: libbladeRF

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j6wv11a0fg5vp4bzxly2l5c6lk8d51a0-libbladeRF-2.0.2
shrinking /nix/store/j6wv11a0fg5vp4bzxly2l5c6lk8d51a0-libbladeRF-2.0.2/bin/bladeRF-fsk
shrinking /nix/store/j6wv11a0fg5vp4bzxly2l5c6lk8d51a0-libbladeRF-2.0.2/bin/bladeRF-cli
shrinking /nix/store/j6wv11a0fg5vp4bzxly2l5c6lk8d51a0-libbladeRF-2.0.2/lib/libbladeRF.so.2
gzipping man pages under /nix/store/j6wv11a0fg5vp4bzxly2l5c6lk8d51a0-libbladeRF-2.0.2/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j6wv11a0fg5vp4bzxly2l5c6lk8d51a0-libbladeRF-2.0.2/lib  /nix/store/j6wv11a0fg5vp4bzxly2l5c6lk8d51a0-libbladeRF-2.0.2/bin
patching script interpreter paths in /nix/store/j6wv11a0fg5vp4bzxly2l5c6lk8d51a0-libbladeRF-2.0.2
checking for references to /build in /nix/store/j6wv11a0fg5vp4bzxly2l5c6lk8d51a0-libbladeRF-2.0.2...
/nix/store/j6wv11a0fg5vp4bzxly2l5c6lk8d51a0-libbladeRF-2.0.2
```
