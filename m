From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-wm: init at 1.9.32
Date: Mon, 15 Oct 2018 14:06:04 +0000
Message-ID: <48465.c429865798@nixpkgs.nixlore.dev>
In-Reply-To: <48465@nixpkgs.nixlore.dev>
References: <48465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48465#issuecomment-429865798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48465&attempt_id=a599a90b-ddfb-4739-9171-d98a71b88e50)

Attempted: deepin.deepin-wm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hphinjgsxdlz7lk57fsp18qj47s7g9sz-deepin-wm-1.9.32
shrinking /nix/store/hphinjgsxdlz7lk57fsp18qj47s7g9sz-deepin-wm-1.9.32/bin/deepin-wm
shrinking /nix/store/hphinjgsxdlz7lk57fsp18qj47s7g9sz-deepin-wm-1.9.32/lib/libdeepin-wm.so.0.0.0
shrinking /nix/store/hphinjgsxdlz7lk57fsp18qj47s7g9sz-deepin-wm-1.9.32/lib/deepin-wm/plugins/libgala-zoom.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hphinjgsxdlz7lk57fsp18qj47s7g9sz-deepin-wm-1.9.32/lib  /nix/store/hphinjgsxdlz7lk57fsp18qj47s7g9sz-deepin-wm-1.9.32/bin
patching script interpreter paths in /nix/store/hphinjgsxdlz7lk57fsp18qj47s7g9sz-deepin-wm-1.9.32
checking for references to /build in /nix/store/hphinjgsxdlz7lk57fsp18qj47s7g9sz-deepin-wm-1.9.32...
/nix/store/hphinjgsxdlz7lk57fsp18qj47s7g9sz-deepin-wm-1.9.32
```
