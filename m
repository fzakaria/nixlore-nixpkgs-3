From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 2.12.0 -> 2.13.1
Date: Mon, 22 Oct 2018 20:15:44 +0000
Message-ID: <48550.c431967241@nixpkgs.nixlore.dev>
In-Reply-To: <48550@nixpkgs.nixlore.dev>
References: <48550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48550#issuecomment-431967241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48550&attempt_id=8a1167fc-da1c-44fe-917e-e9a17bb71a9b)

Attempted: systemd, apparmor-parser

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ki1q9w9x5lywhhv50r3j6s7x21hvhqkb-systemd-239-man
gzipping man pages under /nix/store/ki1q9w9x5lywhhv50r3j6s7x21hvhqkb-systemd-239-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ki1q9w9x5lywhhv50r3j6s7x21hvhqkb-systemd-239-man
checking for references to /build in /nix/store/ki1q9w9x5lywhhv50r3j6s7x21hvhqkb-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/jp5vsjyndxzcrw8cc5m30cia70xbx2k7-systemd-239-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jp5vsjyndxzcrw8cc5m30cia70xbx2k7-systemd-239-dev/lib
patching script interpreter paths in /nix/store/jp5vsjyndxzcrw8cc5m30cia70xbx2k7-systemd-239-dev
checking for references to /build in /nix/store/jp5vsjyndxzcrw8cc5m30cia70xbx2k7-systemd-239-dev...
```
