From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.23 -> 1.24
Date: Tue, 19 Jun 2018 10:46:30 +0000
Message-ID: <42221.c398356459@nixpkgs.nixlore.dev>
In-Reply-To: <42221@nixpkgs.nixlore.dev>
References: <42221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42221#issuecomment-398356459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42221&attempt_id=d4be7e5e-484e-42c1-9686-335ba7abcc83)

Attempted: pkcs11helper

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v98rnf3av492y1j7lzn556zwf5l321x4-pkcs11-helper-1.24
shrinking /nix/store/v98rnf3av492y1j7lzn556zwf5l321x4-pkcs11-helper-1.24/lib/libpkcs11-helper.so.1.0.0
gzipping man pages under /nix/store/v98rnf3av492y1j7lzn556zwf5l321x4-pkcs11-helper-1.24/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v98rnf3av492y1j7lzn556zwf5l321x4-pkcs11-helper-1.24/lib
patching script interpreter paths in /nix/store/v98rnf3av492y1j7lzn556zwf5l321x4-pkcs11-helper-1.24
checking for references to /build in /nix/store/v98rnf3av492y1j7lzn556zwf5l321x4-pkcs11-helper-1.24...
/nix/store/v98rnf3av492y1j7lzn556zwf5l321x4-pkcs11-helper-1.24
```
