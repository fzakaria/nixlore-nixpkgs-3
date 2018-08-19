From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testdisk-photorec: init at 7.0
Date: Sun, 19 Aug 2018 13:37:02 +0000
Message-ID: <45329.c414128379@nixpkgs.nixlore.dev>
In-Reply-To: <45329@nixpkgs.nixlore.dev>
References: <45329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45329#issuecomment-414128379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45329&attempt_id=9772e455-8f62-4209-be76-3b4bef9836a8)

Attempted: testdisk-photorec

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/40wcvhv5r3ybch1bx6q4vy2wfkl5a2yc-testdisk-photorec-7.0
shrinking /nix/store/40wcvhv5r3ybch1bx6q4vy2wfkl5a2yc-testdisk-photorec-7.0/bin/testdisk
shrinking /nix/store/40wcvhv5r3ybch1bx6q4vy2wfkl5a2yc-testdisk-photorec-7.0/bin/fidentify
shrinking /nix/store/40wcvhv5r3ybch1bx6q4vy2wfkl5a2yc-testdisk-photorec-7.0/bin/photorec
gzipping man pages under /nix/store/40wcvhv5r3ybch1bx6q4vy2wfkl5a2yc-testdisk-photorec-7.0/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/40wcvhv5r3ybch1bx6q4vy2wfkl5a2yc-testdisk-photorec-7.0/bin
patching script interpreter paths in /nix/store/40wcvhv5r3ybch1bx6q4vy2wfkl5a2yc-testdisk-photorec-7.0
checking for references to /build in /nix/store/40wcvhv5r3ybch1bx6q4vy2wfkl5a2yc-testdisk-photorec-7.0...
```
