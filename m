From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-shortcut-viewer: init at 1.3.5
Date: Tue, 04 Sep 2018 12:15:58 +0000
Message-ID: <46037.c418345095@nixpkgs.nixlore.dev>
In-Reply-To: <46037@nixpkgs.nixlore.dev>
References: <46037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46037#issuecomment-418345095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46037&attempt_id=f67b82e7-aa1c-46c4-8db1-98f11343da6d)

Attempted: deepin.deepin-shortcut-viewer, deepin.deepin-terminal

Partial log (click to expand)
```
-- Installing: /nix/store/mnb1n0z86v8p455j4d2h958rnqhaf2w1-deepin-terminal-3.0.3/share/applications/deepin-terminal.desktop
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mnb1n0z86v8p455j4d2h958rnqhaf2w1-deepin-terminal-3.0.3
shrinking /nix/store/mnb1n0z86v8p455j4d2h958rnqhaf2w1-deepin-terminal-3.0.3/bin/deepin-terminal
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mnb1n0z86v8p455j4d2h958rnqhaf2w1-deepin-terminal-3.0.3/lib  /nix/store/mnb1n0z86v8p455j4d2h958rnqhaf2w1-deepin-terminal-3.0.3/bin
patching script interpreter paths in /nix/store/mnb1n0z86v8p455j4d2h958rnqhaf2w1-deepin-terminal-3.0.3
checking for references to /build in /nix/store/mnb1n0z86v8p455j4d2h958rnqhaf2w1-deepin-terminal-3.0.3...
```
