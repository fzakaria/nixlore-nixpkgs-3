From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gp2c: 0.0.11 -> 0.0.11pl1
Date: Sat, 10 Nov 2018 02:12:09 +0000
Message-ID: <50102.c437550159@nixpkgs.nixlore.dev>
In-Reply-To: <50102@nixpkgs.nixlore.dev>
References: <50102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50102#issuecomment-437550159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50102&attempt_id=47d7d97b-6391-49cf-9142-864d7612cb0c)

Attempted: gp2c

Partial log (click to expand)
```
make[1]: Leaving directory '/build/gp2c-0.0.11pl1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5p74lghdb5f8yvrh2gxjp0py99gj7cfc-gp2c-0.0.11pl1
shrinking /nix/store/5p74lghdb5f8yvrh2gxjp0py99gj7cfc-gp2c-0.0.11pl1/bin/gp2c
gzipping man pages under /nix/store/5p74lghdb5f8yvrh2gxjp0py99gj7cfc-gp2c-0.0.11pl1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5p74lghdb5f8yvrh2gxjp0py99gj7cfc-gp2c-0.0.11pl1/bin
patching script interpreter paths in /nix/store/5p74lghdb5f8yvrh2gxjp0py99gj7cfc-gp2c-0.0.11pl1
/nix/store/5p74lghdb5f8yvrh2gxjp0py99gj7cfc-gp2c-0.0.11pl1/bin/gp2c-run: interpreter directive changed from "/bin/sh -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/5p74lghdb5f8yvrh2gxjp0py99gj7cfc-gp2c-0.0.11pl1...
```
