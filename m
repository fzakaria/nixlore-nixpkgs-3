From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 11:52:20 +0000
Message-ID: <50302.c438239676@nixpkgs.nixlore.dev>
In-Reply-To: <50302@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#issuecomment-438239676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50302&attempt_id=9f442b27-46ce-4eea-8eb7-eca667f00ad8)

Attempted: libredirect

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f414hjmb0y45a65qsxh8r6yzlc2bk6gi-libredirect-0/lib
patching script interpreter paths in /nix/store/f414hjmb0y45a65qsxh8r6yzlc2bk6gi-libredirect-0
checking for references to /build in /nix/store/f414hjmb0y45a65qsxh8r6yzlc2bk6gi-libredirect-0...
shrinking RPATHs of ELF executables and libraries in /nix/store/48r5rfdqfi1lqjlpcq6vvzl4xg9826ys-libredirect-0-hook
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/48r5rfdqfi1lqjlpcq6vvzl4xg9826ys-libredirect-0-hook
checking for references to /build in /nix/store/48r5rfdqfi1lqjlpcq6vvzl4xg9826ys-libredirect-0-hook...
running install tests
/nix/store/f414hjmb0y45a65qsxh8r6yzlc2bk6gi-libredirect-0
```
