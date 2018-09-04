From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-menu: init at 3.3.10
Date: Tue, 04 Sep 2018 02:11:09 +0000
Message-ID: <46022.c418220601@nixpkgs.nixlore.dev>
In-Reply-To: <46022@nixpkgs.nixlore.dev>
References: <46022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46022#issuecomment-418220601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46022&attempt_id=8892f283-d482-467a-bb1d-7fd238a3b942)

Attempted: deepin.deepin-terminal

Partial log (click to expand)
```
-- Installing: /nix/store/v6hhy87i97cz3icigyrxhqdx221pk9ln-deepin-terminal-3.0.3/share/applications/deepin-terminal.desktop
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v6hhy87i97cz3icigyrxhqdx221pk9ln-deepin-terminal-3.0.3
shrinking /nix/store/v6hhy87i97cz3icigyrxhqdx221pk9ln-deepin-terminal-3.0.3/bin/deepin-terminal
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6hhy87i97cz3icigyrxhqdx221pk9ln-deepin-terminal-3.0.3/lib  /nix/store/v6hhy87i97cz3icigyrxhqdx221pk9ln-deepin-terminal-3.0.3/bin
patching script interpreter paths in /nix/store/v6hhy87i97cz3icigyrxhqdx221pk9ln-deepin-terminal-3.0.3
checking for references to /build in /nix/store/v6hhy87i97cz3icigyrxhqdx221pk9ln-deepin-terminal-3.0.3...
```
