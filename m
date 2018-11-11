From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: 0.7.13 -> 0.7.14
Date: Sun, 11 Nov 2018 00:46:29 +0000
Message-ID: <50171.c437633928@nixpkgs.nixlore.dev>
In-Reply-To: <50171@nixpkgs.nixlore.dev>
References: <50171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50171#issuecomment-437633928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50171&attempt_id=00c1fcfe-748f-49fd-a52b-a56219884940)

Attempted: fwupd, gnome3.gpaste, gnome3.gnome-music, gnome3.polari, transporter

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/xgg6q6w8fql84yny3vgd1agi266icjpa-polari-3.28.1/bin/polari
shrinking RPATHs of ELF executables and libraries in /nix/store/xgg6q6w8fql84yny3vgd1agi266icjpa-polari-3.28.1
shrinking /nix/store/xgg6q6w8fql84yny3vgd1agi266icjpa-polari-3.28.1/bin/.polari-wrapped
shrinking /nix/store/xgg6q6w8fql84yny3vgd1agi266icjpa-polari-3.28.1/lib/polari/libpolari-1.0.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xgg6q6w8fql84yny3vgd1agi266icjpa-polari-3.28.1/lib  /nix/store/xgg6q6w8fql84yny3vgd1agi266icjpa-polari-3.28.1/bin
patching script interpreter paths in /nix/store/xgg6q6w8fql84yny3vgd1agi266icjpa-polari-3.28.1
checking for references to /build in /nix/store/xgg6q6w8fql84yny3vgd1agi266icjpa-polari-3.28.1...
error: build of '/nix/store/37inb2mk5n074pbdnvb58nwhqjhcv9hq-Transporter-1.3.3.drv' failed
```
