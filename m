From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keybinder3: 0.3.0 -> 0.3.2
Date: Mon, 19 Nov 2018 13:21:33 +0000
Message-ID: <50718.c439890456@nixpkgs.nixlore.dev>
In-Reply-To: <50718@nixpkgs.nixlore.dev>
References: <50718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50718#issuecomment-439890456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50718&attempt_id=d4f00bc2-0374-48ec-bb06-ebf55101bd84)

Attempted: keybinder3

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wav25zh29iwb6yk8alnmk3jdb5yl5wyb-keybinder3-0.3.2
shrinking /nix/store/wav25zh29iwb6yk8alnmk3jdb5yl5wyb-keybinder3-0.3.2/lib/libkeybinder-3.0.so.0.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wav25zh29iwb6yk8alnmk3jdb5yl5wyb-keybinder3-0.3.2/lib
patching script interpreter paths in /nix/store/wav25zh29iwb6yk8alnmk3jdb5yl5wyb-keybinder3-0.3.2
checking for references to /build in /nix/store/wav25zh29iwb6yk8alnmk3jdb5yl5wyb-keybinder3-0.3.2...
/nix/store/wav25zh29iwb6yk8alnmk3jdb5yl5wyb-keybinder3-0.3.2
```
