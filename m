From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd and libndypes: init at 0.2.0dev3
Date: Sun, 19 Aug 2018 10:29:25 +0000
Message-ID: <44914.c414118284@nixpkgs.nixlore.dev>
In-Reply-To: <44914@nixpkgs.nixlore.dev>
References: <44914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44914#issuecomment-414118284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44914&attempt_id=f1d223ce-ed4d-4ad9-bd91-0b26867ed0c2)

Attempted: libxnd

Partial log (click to expand)
```
/nix/store/k1vvnj94k17lcr04k1i8arslf2nd5lzv-coreutils-8.29/bin/install -c -d -m 755 /nix/store/89i1c8mfxj9z85izwpshmb7xmx5zi3rs-libxnd-0.2.0dev3/share/doc/xnd
cp -R doc/* /nix/store/89i1c8mfxj9z85izwpshmb7xmx5zi3rs-libxnd-0.2.0dev3/share/doc/xnd
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/89i1c8mfxj9z85izwpshmb7xmx5zi3rs-libxnd-0.2.0dev3
shrinking /nix/store/89i1c8mfxj9z85izwpshmb7xmx5zi3rs-libxnd-0.2.0dev3/lib/libxnd.so.0.2.0dev3
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/89i1c8mfxj9z85izwpshmb7xmx5zi3rs-libxnd-0.2.0dev3/lib
patching script interpreter paths in /nix/store/89i1c8mfxj9z85izwpshmb7xmx5zi3rs-libxnd-0.2.0dev3
checking for references to /build in /nix/store/89i1c8mfxj9z85izwpshmb7xmx5zi3rs-libxnd-0.2.0dev3...
/nix/store/89i1c8mfxj9z85izwpshmb7xmx5zi3rs-libxnd-0.2.0dev3
```
