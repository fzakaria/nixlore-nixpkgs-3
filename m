From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 15:09:19 +0000
Message-ID: <50302.c438299835@nixpkgs.nixlore.dev>
In-Reply-To: <50302@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#issuecomment-438299835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50302&attempt_id=8cb0aa00-ee57-437a-ba16-3989af2c7985)

Attempted: libredirect

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i4bdgqqqq4dbr1s8gyj0l6iac2vhikbf-libredirect-0/lib
patching script interpreter paths in /nix/store/i4bdgqqqq4dbr1s8gyj0l6iac2vhikbf-libredirect-0
checking for references to /build in /nix/store/i4bdgqqqq4dbr1s8gyj0l6iac2vhikbf-libredirect-0...
shrinking RPATHs of ELF executables and libraries in /nix/store/fi13dclgy1l294x96rda0rr2qggjs87x-libredirect-0-hook
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fi13dclgy1l294x96rda0rr2qggjs87x-libredirect-0-hook
checking for references to /build in /nix/store/fi13dclgy1l294x96rda0rr2qggjs87x-libredirect-0-hook...
running install tests
/nix/store/i4bdgqqqq4dbr1s8gyj0l6iac2vhikbf-libredirect-0
```
