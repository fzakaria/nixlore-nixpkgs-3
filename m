From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 3.4.3 -> 3.4.4 (bugfix)
Date: Wed, 01 Aug 2018 13:11:07 +0000
Message-ID: <44267.c409569250@nixpkgs.nixlore.dev>
In-Reply-To: <44267@nixpkgs.nixlore.dev>
References: <44267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44267#issuecomment-409569250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44267&attempt_id=ecbee604-af18-4701-a424-f871c3fbee3c)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hn0wcm02f1bvdzcqrzyhnwjs9a3ldp4c-mpv-0.29.0
shrinking /nix/store/hn0wcm02f1bvdzcqrzyhnwjs9a3ldp4c-mpv-0.29.0/bin/.mpv-wrapped
shrinking /nix/store/hn0wcm02f1bvdzcqrzyhnwjs9a3ldp4c-mpv-0.29.0/lib/libmpv.so.1.101.0
gzipping man pages under /nix/store/hn0wcm02f1bvdzcqrzyhnwjs9a3ldp4c-mpv-0.29.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hn0wcm02f1bvdzcqrzyhnwjs9a3ldp4c-mpv-0.29.0/lib  /nix/store/hn0wcm02f1bvdzcqrzyhnwjs9a3ldp4c-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/hn0wcm02f1bvdzcqrzyhnwjs9a3ldp4c-mpv-0.29.0
checking for references to /build in /nix/store/hn0wcm02f1bvdzcqrzyhnwjs9a3ldp4c-mpv-0.29.0...
/nix/store/hn0wcm02f1bvdzcqrzyhnwjs9a3ldp4c-mpv-0.29.0
```
