From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.8 -> 1.9
Date: Fri, 17 Aug 2018 03:51:41 +0000
Message-ID: <45177.c413750133@nixpkgs.nixlore.dev>
In-Reply-To: <45177@nixpkgs.nixlore.dev>
References: <45177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45177#issuecomment-413750133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45177&attempt_id=6defcfd7-7061-4ab5-afb7-92aecfdaa30f)

Attempted: nnn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7z537arml29hixv0rjbnrr4lsszdwf4q-nnn-1.9
shrinking /nix/store/7z537arml29hixv0rjbnrr4lsszdwf4q-nnn-1.9/bin/nnn
gzipping man pages under /nix/store/7z537arml29hixv0rjbnrr4lsszdwf4q-nnn-1.9/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7z537arml29hixv0rjbnrr4lsszdwf4q-nnn-1.9/bin
patching script interpreter paths in /nix/store/7z537arml29hixv0rjbnrr4lsszdwf4q-nnn-1.9
/nix/store/7z537arml29hixv0rjbnrr4lsszdwf4q-nnn-1.9/bin/nlay: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/7z537arml29hixv0rjbnrr4lsszdwf4q-nnn-1.9...
/nix/store/7z537arml29hixv0rjbnrr4lsszdwf4q-nnn-1.9
```
