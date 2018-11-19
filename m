From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-terminal: 3.0.10 -> 3.0.10.2
Date: Mon, 19 Nov 2018 21:55:02 +0000
Message-ID: <50791.c440055539@nixpkgs.nixlore.dev>
In-Reply-To: <50791@nixpkgs.nixlore.dev>
References: <50791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50791#issuecomment-440055539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50791&attempt_id=da9e9fbe-db21-48fb-8a1e-d82a38987f4c)

Attempted: deepin.deepin-terminal

Partial log (click to expand)
```
-- Installing: /nix/store/s5vqd4i1fw0yrfxiigpjixi2r29b8ixf-deepin-terminal-3.0.10.2/share/applications/deepin-terminal.desktop
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s5vqd4i1fw0yrfxiigpjixi2r29b8ixf-deepin-terminal-3.0.10.2
shrinking /nix/store/s5vqd4i1fw0yrfxiigpjixi2r29b8ixf-deepin-terminal-3.0.10.2/bin/deepin-terminal
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s5vqd4i1fw0yrfxiigpjixi2r29b8ixf-deepin-terminal-3.0.10.2/lib  /nix/store/s5vqd4i1fw0yrfxiigpjixi2r29b8ixf-deepin-terminal-3.0.10.2/bin
patching script interpreter paths in /nix/store/s5vqd4i1fw0yrfxiigpjixi2r29b8ixf-deepin-terminal-3.0.10.2
checking for references to /build in /nix/store/s5vqd4i1fw0yrfxiigpjixi2r29b8ixf-deepin-terminal-3.0.10.2...
```
