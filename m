From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-terminal: 3.0.10 -> 3.0.10.2
Date: Mon, 19 Nov 2018 21:53:28 +0000
Message-ID: <50791.c440055090@nixpkgs.nixlore.dev>
In-Reply-To: <50791@nixpkgs.nixlore.dev>
References: <50791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50791#issuecomment-440055090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50791&attempt_id=5e476bbe-8366-4894-8663-d2eeab792930)

Attempted: deepin.deepin-terminal

Partial log (click to expand)
```
-- Installing: /nix/store/c8cyzard1rx5l88fkcj79v2x2ryj3bny-deepin-terminal-3.0.10.2/share/applications/deepin-terminal.desktop
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c8cyzard1rx5l88fkcj79v2x2ryj3bny-deepin-terminal-3.0.10.2
shrinking /nix/store/c8cyzard1rx5l88fkcj79v2x2ryj3bny-deepin-terminal-3.0.10.2/bin/deepin-terminal
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c8cyzard1rx5l88fkcj79v2x2ryj3bny-deepin-terminal-3.0.10.2/lib  /nix/store/c8cyzard1rx5l88fkcj79v2x2ryj3bny-deepin-terminal-3.0.10.2/bin
patching script interpreter paths in /nix/store/c8cyzard1rx5l88fkcj79v2x2ryj3bny-deepin-terminal-3.0.10.2
checking for references to /build in /nix/store/c8cyzard1rx5l88fkcj79v2x2ryj3bny-deepin-terminal-3.0.10.2...
```
