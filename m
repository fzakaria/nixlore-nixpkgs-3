From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testdisk-photorec: init at 7.0
Date: Sun, 19 Aug 2018 13:39:03 +0000
Message-ID: <45329.c414128505@nixpkgs.nixlore.dev>
In-Reply-To: <45329@nixpkgs.nixlore.dev>
References: <45329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45329#issuecomment-414128505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45329&attempt_id=fa0f6f12-7485-4a90-ad7e-c8f6a9f02116)

Attempted: testdisk-photorec

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r1007qsd2zrpdmn1bzqiihyj45lqkyjy-testdisk-photorec-7.0
shrinking /nix/store/r1007qsd2zrpdmn1bzqiihyj45lqkyjy-testdisk-photorec-7.0/bin/fidentify
shrinking /nix/store/r1007qsd2zrpdmn1bzqiihyj45lqkyjy-testdisk-photorec-7.0/bin/photorec
shrinking /nix/store/r1007qsd2zrpdmn1bzqiihyj45lqkyjy-testdisk-photorec-7.0/bin/testdisk
gzipping man pages under /nix/store/r1007qsd2zrpdmn1bzqiihyj45lqkyjy-testdisk-photorec-7.0/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1007qsd2zrpdmn1bzqiihyj45lqkyjy-testdisk-photorec-7.0/bin
patching script interpreter paths in /nix/store/r1007qsd2zrpdmn1bzqiihyj45lqkyjy-testdisk-photorec-7.0
checking for references to /build in /nix/store/r1007qsd2zrpdmn1bzqiihyj45lqkyjy-testdisk-photorec-7.0...
/nix/store/r1007qsd2zrpdmn1bzqiihyj45lqkyjy-testdisk-photorec-7.0
```
