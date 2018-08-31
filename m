From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-terminal: 3.0.0 -> 3.0.3
Date: Fri, 31 Aug 2018 19:24:35 +0000
Message-ID: <45879.c417766246@nixpkgs.nixlore.dev>
In-Reply-To: <45879@nixpkgs.nixlore.dev>
References: <45879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45879#issuecomment-417766246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45879&attempt_id=63cb0c49-fe8f-40ca-9f32-0f775dafd2c2)

Attempted: deepin.deepin-terminal

Partial log (click to expand)
```
-- Installing: /nix/store/zx936gkn5h7c94mg7wxg1d9qcbf3wrpz-deepin-terminal-3.0.3/share/applications/deepin-terminal.desktop
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zx936gkn5h7c94mg7wxg1d9qcbf3wrpz-deepin-terminal-3.0.3
shrinking /nix/store/zx936gkn5h7c94mg7wxg1d9qcbf3wrpz-deepin-terminal-3.0.3/bin/deepin-terminal
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zx936gkn5h7c94mg7wxg1d9qcbf3wrpz-deepin-terminal-3.0.3/lib  /nix/store/zx936gkn5h7c94mg7wxg1d9qcbf3wrpz-deepin-terminal-3.0.3/bin
patching script interpreter paths in /nix/store/zx936gkn5h7c94mg7wxg1d9qcbf3wrpz-deepin-terminal-3.0.3
checking for references to /build in /nix/store/zx936gkn5h7c94mg7wxg1d9qcbf3wrpz-deepin-terminal-3.0.3...
```
