From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 5.2.0 -> 5.2.1
Date: Mon, 19 Nov 2018 15:22:01 +0000
Message-ID: <50737.c439929529@nixpkgs.nixlore.dev>
In-Reply-To: <50737@nixpkgs.nixlore.dev>
References: <50737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50737#issuecomment-439929529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50737&attempt_id=e892aae8-efa6-429e-89af-df457670e4e2)

Attempted: granite

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q3pndciw940n93fh9j6xpj0bc1mjp55l-granite-5.2.1
shrinking /nix/store/q3pndciw940n93fh9j6xpj0bc1mjp55l-granite-5.2.1/bin/granite-demo
shrinking /nix/store/q3pndciw940n93fh9j6xpj0bc1mjp55l-granite-5.2.1/lib/libgranite.so.5.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q3pndciw940n93fh9j6xpj0bc1mjp55l-granite-5.2.1/lib  /nix/store/q3pndciw940n93fh9j6xpj0bc1mjp55l-granite-5.2.1/bin
patching script interpreter paths in /nix/store/q3pndciw940n93fh9j6xpj0bc1mjp55l-granite-5.2.1
checking for references to /build in /nix/store/q3pndciw940n93fh9j6xpj0bc1mjp55l-granite-5.2.1...
```
