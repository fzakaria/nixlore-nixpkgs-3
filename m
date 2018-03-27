From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon-terminal: fixes "Using the 'memory' GSettings backend" issue
Date: Tue, 27 Mar 2018 21:50:58 +0000
Message-ID: <37896.c376687718@nixpkgs.nixlore.dev>
In-Reply-To: <37896@nixpkgs.nixlore.dev>
References: <37896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37896#issuecomment-376687718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37896&attempt_id=52b08a18-e815-4886-9f3f-e6a0d0d3dd55)

Attempted: pantheon.pantheon-terminal

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/gri4bmwqvbxl05hm7yxkszi94qfzci9c-pantheon-terminal-0.4.3/bin/pantheon-terminal
shrinking RPATHs of ELF executables and libraries in /nix/store/gri4bmwqvbxl05hm7yxkszi94qfzci9c-pantheon-terminal-0.4.3
shrinking /nix/store/gri4bmwqvbxl05hm7yxkszi94qfzci9c-pantheon-terminal-0.4.3/bin/.pantheon-terminal-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gri4bmwqvbxl05hm7yxkszi94qfzci9c-pantheon-terminal-0.4.3/bin
patching script interpreter paths in /nix/store/gri4bmwqvbxl05hm7yxkszi94qfzci9c-pantheon-terminal-0.4.3
checking for references to /build in /nix/store/gri4bmwqvbxl05hm7yxkszi94qfzci9c-pantheon-terminal-0.4.3...
```
