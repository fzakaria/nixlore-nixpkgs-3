From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xosview2: 2.2.2 -> 2.3.0
Date: Sun, 18 Nov 2018 23:11:21 +0000
Message-ID: <50533.c439734756@nixpkgs.nixlore.dev>
In-Reply-To: <50533@nixpkgs.nixlore.dev>
References: <50533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50533#issuecomment-439734756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50533&attempt_id=65aed5a5-499e-4d74-b5d1-095895870d0b)

Attempted: xosview2

Partial log (click to expand)
```
/nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/install -c -m 0644 ./Xdefaults /nix/store/50d9cyy1cw1nf22lcrhhbx9w73n856vf-xosview2-2.3.0/share/X11/app-defaults/XOsview2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/50d9cyy1cw1nf22lcrhhbx9w73n856vf-xosview2-2.3.0
shrinking /nix/store/50d9cyy1cw1nf22lcrhhbx9w73n856vf-xosview2-2.3.0/bin/xosview2
gzipping man pages under /nix/store/50d9cyy1cw1nf22lcrhhbx9w73n856vf-xosview2-2.3.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/50d9cyy1cw1nf22lcrhhbx9w73n856vf-xosview2-2.3.0/bin
patching script interpreter paths in /nix/store/50d9cyy1cw1nf22lcrhhbx9w73n856vf-xosview2-2.3.0
checking for references to /build in /nix/store/50d9cyy1cw1nf22lcrhhbx9w73n856vf-xosview2-2.3.0...
/nix/store/50d9cyy1cw1nf22lcrhhbx9w73n856vf-xosview2-2.3.0
```
