From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-terminal: 3.0.0 -> 3.0.3
Date: Fri, 31 Aug 2018 19:25:22 +0000
Message-ID: <45879.c417766435@nixpkgs.nixlore.dev>
In-Reply-To: <45879@nixpkgs.nixlore.dev>
References: <45879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45879#issuecomment-417766435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45879&attempt_id=1eaa2434-8c1a-4a3a-9fa2-ec2014e8f04c)

Attempted: deepin.deepin-terminal

Partial log (click to expand)
```
-- Installing: /nix/store/hyknakxhnbv6wi2dwgj920gfknr2k1q4-deepin-terminal-3.0.3/share/applications/deepin-terminal.desktop
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hyknakxhnbv6wi2dwgj920gfknr2k1q4-deepin-terminal-3.0.3
shrinking /nix/store/hyknakxhnbv6wi2dwgj920gfknr2k1q4-deepin-terminal-3.0.3/bin/deepin-terminal
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hyknakxhnbv6wi2dwgj920gfknr2k1q4-deepin-terminal-3.0.3/lib  /nix/store/hyknakxhnbv6wi2dwgj920gfknr2k1q4-deepin-terminal-3.0.3/bin
patching script interpreter paths in /nix/store/hyknakxhnbv6wi2dwgj920gfknr2k1q4-deepin-terminal-3.0.3
checking for references to /build in /nix/store/hyknakxhnbv6wi2dwgj920gfknr2k1q4-deepin-terminal-3.0.3...
```
