From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gp2c: 0.0.10 -> 0.0.10pl1
Date: Fri, 16 Mar 2018 19:59:57 +0000
Message-ID: <37194.c373828539@nixpkgs.nixlore.dev>
In-Reply-To: <37194@nixpkgs.nixlore.dev>
References: <37194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37194#issuecomment-373828539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37194&attempt_id=1df922ea-dfae-4e50-bda1-56c56cf4d62b)

Attempted: gp2c

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pjq21m7zzlpib62148y51kgncqi5piw1-gp2c-0.0.10pl1
shrinking /nix/store/pjq21m7zzlpib62148y51kgncqi5piw1-gp2c-0.0.10pl1/bin/gp2c
gzipping man pages under /nix/store/pjq21m7zzlpib62148y51kgncqi5piw1-gp2c-0.0.10pl1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pjq21m7zzlpib62148y51kgncqi5piw1-gp2c-0.0.10pl1/bin
patching script interpreter paths in /nix/store/pjq21m7zzlpib62148y51kgncqi5piw1-gp2c-0.0.10pl1
/nix/store/pjq21m7zzlpib62148y51kgncqi5piw1-gp2c-0.0.10pl1/bin/gp2c-run: interpreter directive changed from "/bin/sh -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh -e"
checking for references to /build in /nix/store/pjq21m7zzlpib62148y51kgncqi5piw1-gp2c-0.0.10pl1...
/nix/store/pjq21m7zzlpib62148y51kgncqi5piw1-gp2c-0.0.10pl1
```
