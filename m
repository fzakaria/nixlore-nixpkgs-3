From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-unix: 1.10.5 -> 1.11.0
Date: Mon, 19 Nov 2018 22:08:58 +0000
Message-ID: <50793.c440059526@nixpkgs.nixlore.dev>
In-Reply-To: <50793@nixpkgs.nixlore.dev>
References: <50793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50793#issuecomment-440059526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50793&attempt_id=d98a4ad0-ced3-4371-b2fc-b43105965b8e)

Attempted: duo-unix

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0
shrinking /nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0/sbin/login_duo
shrinking /nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0/lib/security/pam_duo.so
gzipping man pages under /nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0/lib  /nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0/sbin
patching script interpreter paths in /nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0
checking for references to /build in /nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0...
moving /nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0/sbin/* to /nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0/bin
/nix/store/y2i9gr7ylirsv8q0zxc96xzzvyifsrhr-duo-unix-1.11.0
```
