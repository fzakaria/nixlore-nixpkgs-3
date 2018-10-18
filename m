From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 2.12.0 -> 2.13.1
Date: Thu, 18 Oct 2018 19:37:15 +0000
Message-ID: <48550.c431135276@nixpkgs.nixlore.dev>
In-Reply-To: <48550@nixpkgs.nixlore.dev>
References: <48550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48550#issuecomment-431135276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48550&attempt_id=5bf039c6-588a-4bbb-8ec9-24a52385a38a)

Attempted: systemd, apparmor-parser

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/a5ivwnabyllxkxn3fbc3lv4mxj8nfa9j-systemd-239-man
gzipping man pages under /nix/store/a5ivwnabyllxkxn3fbc3lv4mxj8nfa9j-systemd-239-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a5ivwnabyllxkxn3fbc3lv4mxj8nfa9j-systemd-239-man
checking for references to /build in /nix/store/a5ivwnabyllxkxn3fbc3lv4mxj8nfa9j-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/n33zrqk0ymsmagi4yk9s4j5drmmf20xd-systemd-239-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n33zrqk0ymsmagi4yk9s4j5drmmf20xd-systemd-239-dev/lib
patching script interpreter paths in /nix/store/n33zrqk0ymsmagi4yk9s4j5drmmf20xd-systemd-239-dev
checking for references to /build in /nix/store/n33zrqk0ymsmagi4yk9s4j5drmmf20xd-systemd-239-dev...
```
