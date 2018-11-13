From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengrok: 0.12.1.5 -> 1.0
Date: Tue, 13 Nov 2018 23:02:14 +0000
Message-ID: <50334.c438471691@nixpkgs.nixlore.dev>
In-Reply-To: <50334@nixpkgs.nixlore.dev>
References: <50334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50334#issuecomment-438471691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50334&attempt_id=f5d59782-fdf5-43e1-b7b9-3adcb6b2e24d)

Attempted: opengrok

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ffg9ihx0wfrw5hp10pknv9zrsd5xa9qb-opengrok-1.0
gzipping man pages under /nix/store/ffg9ihx0wfrw5hp10pknv9zrsd5xa9qb-opengrok-1.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ffg9ihx0wfrw5hp10pknv9zrsd5xa9qb-opengrok-1.0/lib  /nix/store/ffg9ihx0wfrw5hp10pknv9zrsd5xa9qb-opengrok-1.0/bin
patching script interpreter paths in /nix/store/ffg9ihx0wfrw5hp10pknv9zrsd5xa9qb-opengrok-1.0
/nix/store/ffg9ihx0wfrw5hp10pknv9zrsd5xa9qb-opengrok-1.0/bin/Groups: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ffg9ihx0wfrw5hp10pknv9zrsd5xa9qb-opengrok-1.0/bin/Messages: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ffg9ihx0wfrw5hp10pknv9zrsd5xa9qb-opengrok-1.0/bin/.OpenGrok-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ffg9ihx0wfrw5hp10pknv9zrsd5xa9qb-opengrok-1.0...
/nix/store/ffg9ihx0wfrw5hp10pknv9zrsd5xa9qb-opengrok-1.0
```
