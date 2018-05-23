From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.44 -> 5.45
Date: Wed, 23 May 2018 01:59:35 +0000
Message-ID: <40950.c391196003@nixpkgs.nixlore.dev>
In-Reply-To: <40950@nixpkgs.nixlore.dev>
References: <40950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40950#issuecomment-391196003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40950&attempt_id=85886fa8-09f1-41e5-92a6-500f18b360e3)

Attempted: stunnel

Partial log (click to expand)
```
/nix/store/7s4vc01h5glyylky8hsjfbmyxdfr44wl-stunnel-5.45
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7s4vc01h5glyylky8hsjfbmyxdfr44wl-stunnel-5.45
shrinking /nix/store/7s4vc01h5glyylky8hsjfbmyxdfr44wl-stunnel-5.45/bin/stunnel
shrinking /nix/store/7s4vc01h5glyylky8hsjfbmyxdfr44wl-stunnel-5.45/lib/stunnel/libstunnel.so
gzipping man pages under /nix/store/7s4vc01h5glyylky8hsjfbmyxdfr44wl-stunnel-5.45/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7s4vc01h5glyylky8hsjfbmyxdfr44wl-stunnel-5.45/lib  /nix/store/7s4vc01h5glyylky8hsjfbmyxdfr44wl-stunnel-5.45/bin
patching script interpreter paths in /nix/store/7s4vc01h5glyylky8hsjfbmyxdfr44wl-stunnel-5.45
checking for references to /build in /nix/store/7s4vc01h5glyylky8hsjfbmyxdfr44wl-stunnel-5.45...
```
