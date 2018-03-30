From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.5.0 -> 1.5.1
Date: Fri, 30 Mar 2018 23:56:38 +0000
Message-ID: <38156.c377648494@nixpkgs.nixlore.dev>
In-Reply-To: <38156@nixpkgs.nixlore.dev>
References: <38156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38156#issuecomment-377648494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38156&attempt_id=e9c176f1-ebe7-4bd8-8454-ab3d977916a3)

Attempted: rofi

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rzgrg39hw115rmgjvp74hha615i3pjdv-rofi-1.5.1
shrinking /nix/store/rzgrg39hw115rmgjvp74hha615i3pjdv-rofi-1.5.1/bin/rofi
gzipping man pages under /nix/store/rzgrg39hw115rmgjvp74hha615i3pjdv-rofi-1.5.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rzgrg39hw115rmgjvp74hha615i3pjdv-rofi-1.5.1/lib  /nix/store/rzgrg39hw115rmgjvp74hha615i3pjdv-rofi-1.5.1/bin
patching script interpreter paths in /nix/store/rzgrg39hw115rmgjvp74hha615i3pjdv-rofi-1.5.1
checking for references to /tmp/nix-build-rofi-1.5.1.drv-0 in /nix/store/rzgrg39hw115rmgjvp74hha615i3pjdv-rofi-1.5.1...
/nix/store/rzgrg39hw115rmgjvp74hha615i3pjdv-rofi-1.5.1
```
