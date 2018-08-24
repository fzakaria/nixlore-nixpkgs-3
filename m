From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.25 -> 1.25.1
Date: Fri, 24 Aug 2018 06:38:14 +0000
Message-ID: <45546.c415666226@nixpkgs.nixlore.dev>
In-Reply-To: <45546@nixpkgs.nixlore.dev>
References: <45546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45546#issuecomment-415666226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45546&attempt_id=a4f37000-02c4-4c83-be27-0217b3a39383)

Attempted: pkcs11helper

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yk55ckq9gj9dl1kvz235qck3ixwwjydr-pkcs11-helper-1.25.1
shrinking /nix/store/yk55ckq9gj9dl1kvz235qck3ixwwjydr-pkcs11-helper-1.25.1/lib/libpkcs11-helper.so.1.0.0
gzipping man pages under /nix/store/yk55ckq9gj9dl1kvz235qck3ixwwjydr-pkcs11-helper-1.25.1/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/yk55ckq9gj9dl1kvz235qck3ixwwjydr-pkcs11-helper-1.25.1/lib
patching script interpreter paths in /nix/store/yk55ckq9gj9dl1kvz235qck3ixwwjydr-pkcs11-helper-1.25.1
checking for references to /build in /nix/store/yk55ckq9gj9dl1kvz235qck3ixwwjydr-pkcs11-helper-1.25.1...
/nix/store/yk55ckq9gj9dl1kvz235qck3ixwwjydr-pkcs11-helper-1.25.1
```
