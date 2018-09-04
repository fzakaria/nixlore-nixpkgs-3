From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-shortcut-viewer: init at 1.3.5
Date: Tue, 04 Sep 2018 12:15:21 +0000
Message-ID: <46037.c418344943@nixpkgs.nixlore.dev>
In-Reply-To: <46037@nixpkgs.nixlore.dev>
References: <46037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46037#issuecomment-418344943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46037&attempt_id=81070c8e-3272-4ceb-ab28-f4f849a9224f)

Attempted: deepin.deepin-shortcut-viewer, deepin.deepin-terminal

Partial log (click to expand)
```
-- Installing: /nix/store/k4q28sgwpy74z4p5x5fpd9py1r5yk7rm-deepin-terminal-3.0.3/share/applications/deepin-terminal.desktop
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k4q28sgwpy74z4p5x5fpd9py1r5yk7rm-deepin-terminal-3.0.3
shrinking /nix/store/k4q28sgwpy74z4p5x5fpd9py1r5yk7rm-deepin-terminal-3.0.3/bin/deepin-terminal
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4q28sgwpy74z4p5x5fpd9py1r5yk7rm-deepin-terminal-3.0.3/lib  /nix/store/k4q28sgwpy74z4p5x5fpd9py1r5yk7rm-deepin-terminal-3.0.3/bin
patching script interpreter paths in /nix/store/k4q28sgwpy74z4p5x5fpd9py1r5yk7rm-deepin-terminal-3.0.3
checking for references to /build in /nix/store/k4q28sgwpy74z4p5x5fpd9py1r5yk7rm-deepin-terminal-3.0.3...
```
