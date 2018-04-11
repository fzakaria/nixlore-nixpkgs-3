From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.2.0 -> 0.2.1
Date: Wed, 11 Apr 2018 15:42:54 +0000
Message-ID: <38770.c380499434@nixpkgs.nixlore.dev>
In-Reply-To: <38770@nixpkgs.nixlore.dev>
References: <38770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38770#issuecomment-380499434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38770&attempt_id=4c7a0fc2-3d90-4eb0-82e2-867ac9bd6477)

Attempted: bubblewrap

Partial log (click to expand)
```
make[1]: Leaving directory '/build/bubblewrap-0.2.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/isgpzi9xyhj2p1kxsfyixhlp6077j8za-bubblewrap-0.2.1
shrinking /nix/store/isgpzi9xyhj2p1kxsfyixhlp6077j8za-bubblewrap-0.2.1/bin/bwrap
gzipping man pages under /nix/store/isgpzi9xyhj2p1kxsfyixhlp6077j8za-bubblewrap-0.2.1/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/isgpzi9xyhj2p1kxsfyixhlp6077j8za-bubblewrap-0.2.1/bin
patching script interpreter paths in /nix/store/isgpzi9xyhj2p1kxsfyixhlp6077j8za-bubblewrap-0.2.1
checking for references to /build in /nix/store/isgpzi9xyhj2p1kxsfyixhlp6077j8za-bubblewrap-0.2.1...
/nix/store/isgpzi9xyhj2p1kxsfyixhlp6077j8za-bubblewrap-0.2.1
```
