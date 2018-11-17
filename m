From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-file-utils: use patch for font media type
Date: Sat, 17 Nov 2018 12:33:07 +0000
Message-ID: <50493.c439613322@nixpkgs.nixlore.dev>
In-Reply-To: <50493@nixpkgs.nixlore.dev>
References: <50493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50493#issuecomment-439613322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50493&attempt_id=e145c094-9075-4b67-9a46-1ea9db15d6a5)

Attempted: desktop-file-utils

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yvsy1qp0p73pcna0qijgc8anjdqghqm2-desktop-file-utils-0.23
shrinking /nix/store/yvsy1qp0p73pcna0qijgc8anjdqghqm2-desktop-file-utils-0.23/bin/desktop-file-validate
shrinking /nix/store/yvsy1qp0p73pcna0qijgc8anjdqghqm2-desktop-file-utils-0.23/bin/update-desktop-database
shrinking /nix/store/yvsy1qp0p73pcna0qijgc8anjdqghqm2-desktop-file-utils-0.23/bin/desktop-file-install
gzipping man pages under /nix/store/yvsy1qp0p73pcna0qijgc8anjdqghqm2-desktop-file-utils-0.23/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvsy1qp0p73pcna0qijgc8anjdqghqm2-desktop-file-utils-0.23/bin
patching script interpreter paths in /nix/store/yvsy1qp0p73pcna0qijgc8anjdqghqm2-desktop-file-utils-0.23
checking for references to /build in /nix/store/yvsy1qp0p73pcna0qijgc8anjdqghqm2-desktop-file-utils-0.23...
/nix/store/yvsy1qp0p73pcna0qijgc8anjdqghqm2-desktop-file-utils-0.23
```
