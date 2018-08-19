From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd and libndypes: init at 0.2.0dev3
Date: Sun, 19 Aug 2018 10:22:25 +0000
Message-ID: <44914.c414117918@nixpkgs.nixlore.dev>
In-Reply-To: <44914@nixpkgs.nixlore.dev>
References: <44914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44914#issuecomment-414117918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44914&attempt_id=b081f44e-124a-4b7e-842b-a22fa01677d8)

Attempted: libxnd

Partial log (click to expand)
```
/nix/store/llyw6zn8bhwj6zw6lzdlxyd25bk0bwn1-coreutils-8.29/bin/install -c -d -m 755 /nix/store/cwiyq6sw0x46bwpjjsc1h1jgn05rqwzq-libxnd-0.2.0dev3/share/doc/xnd
cp -R doc/* /nix/store/cwiyq6sw0x46bwpjjsc1h1jgn05rqwzq-libxnd-0.2.0dev3/share/doc/xnd
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cwiyq6sw0x46bwpjjsc1h1jgn05rqwzq-libxnd-0.2.0dev3
shrinking /nix/store/cwiyq6sw0x46bwpjjsc1h1jgn05rqwzq-libxnd-0.2.0dev3/lib/libxnd.so.0.2.0dev3
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cwiyq6sw0x46bwpjjsc1h1jgn05rqwzq-libxnd-0.2.0dev3/lib
patching script interpreter paths in /nix/store/cwiyq6sw0x46bwpjjsc1h1jgn05rqwzq-libxnd-0.2.0dev3
checking for references to /build in /nix/store/cwiyq6sw0x46bwpjjsc1h1jgn05rqwzq-libxnd-0.2.0dev3...
/nix/store/cwiyq6sw0x46bwpjjsc1h1jgn05rqwzq-libxnd-0.2.0dev3
```
