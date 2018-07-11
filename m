From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3fs: 1.83 -> 1.84
Date: Wed, 11 Jul 2018 12:23:00 +0000
Message-ID: <43345.c404149831@nixpkgs.nixlore.dev>
In-Reply-To: <43345@nixpkgs.nixlore.dev>
References: <43345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43345#issuecomment-404149831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43345&attempt_id=04340815-128a-4a45-9803-3ba5e19d2eee)

Attempted: s3fs

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-s3fs-fuse-1.84.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i8aa5hwv90xrf5kyaj40x6bzblp9c4fn-s3fs-fuse-1.84
shrinking /nix/store/i8aa5hwv90xrf5kyaj40x6bzblp9c4fn-s3fs-fuse-1.84/bin/s3fs
gzipping man pages under /nix/store/i8aa5hwv90xrf5kyaj40x6bzblp9c4fn-s3fs-fuse-1.84/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8aa5hwv90xrf5kyaj40x6bzblp9c4fn-s3fs-fuse-1.84/bin 
patching script interpreter paths in /nix/store/i8aa5hwv90xrf5kyaj40x6bzblp9c4fn-s3fs-fuse-1.84
checking for references to /tmp/nix-build-s3fs-fuse-1.84.drv-0 in /nix/store/i8aa5hwv90xrf5kyaj40x6bzblp9c4fn-s3fs-fuse-1.84...
/nix/store/i8aa5hwv90xrf5kyaj40x6bzblp9c4fn-s3fs-fuse-1.84
```
