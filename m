From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: 1.7.2 -> 1.7.3
Date: Fri, 10 Aug 2018 09:26:03 +0000
Message-ID: <44862.c412029173@nixpkgs.nixlore.dev>
In-Reply-To: <44862@nixpkgs.nixlore.dev>
References: <44862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44862#issuecomment-412029173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44862&attempt_id=5d37a53f-77e4-43bb-91c3-694e9da71b16)

Attempted: pass

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f4ja2xz5a4i6nhm7d1540war04n317qb-password-store-1.7.3
gzipping man pages under /nix/store/f4ja2xz5a4i6nhm7d1540war04n317qb-password-store-1.7.3/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f4ja2xz5a4i6nhm7d1540war04n317qb-password-store-1.7.3/lib  /nix/store/f4ja2xz5a4i6nhm7d1540war04n317qb-password-store-1.7.3/bin
patching script interpreter paths in /nix/store/f4ja2xz5a4i6nhm7d1540war04n317qb-password-store-1.7.3
/nix/store/f4ja2xz5a4i6nhm7d1540war04n317qb-password-store-1.7.3/bin/passmenu: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/f4ja2xz5a4i6nhm7d1540war04n317qb-password-store-1.7.3/bin/pass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/f4ja2xz5a4i6nhm7d1540war04n317qb-password-store-1.7.3...
/nix/store/f4ja2xz5a4i6nhm7d1540war04n317qb-password-store-1.7.3
```
