From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spice: 0.13.3 -> 0.14.0
Date: Mon, 26 Mar 2018 00:04:55 +0000
Message-ID: <37813.c376014718@nixpkgs.nixlore.dev>
In-Reply-To: <37813@nixpkgs.nixlore.dev>
References: <37813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37813#issuecomment-376014718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37813&attempt_id=e1974304-d6b8-4bfb-b14e-95f7e4f48625)

Attempted: spice

Partial log (click to expand)
```
make[1]: Leaving directory '/build/spice-0.14.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1j5ds590a5zbq8vd6ckba0r23jnmznwd-spice-0.14.0
shrinking /nix/store/1j5ds590a5zbq8vd6ckba0r23jnmznwd-spice-0.14.0/lib/libspice-server.so.1.12.4
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1j5ds590a5zbq8vd6ckba0r23jnmznwd-spice-0.14.0/lib
patching script interpreter paths in /nix/store/1j5ds590a5zbq8vd6ckba0r23jnmznwd-spice-0.14.0
checking for references to /build in /nix/store/1j5ds590a5zbq8vd6ckba0r23jnmznwd-spice-0.14.0...
/nix/store/1j5ds590a5zbq8vd6ckba0r23jnmznwd-spice-0.14.0
```
