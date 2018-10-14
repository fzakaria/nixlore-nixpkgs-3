From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbc: 1.3 -> 1.4
Date: Sun, 14 Oct 2018 01:59:24 +0000
Message-ID: <48361.c429589894@nixpkgs.nixlore.dev>
In-Reply-To: <48361@nixpkgs.nixlore.dev>
References: <48361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48361#issuecomment-429589894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48361&attempt_id=6eeff4ba-c7d4-431c-8f48-8d958f3f28e7)

Attempted: sbc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x1j9rcga92fkpll33hpfbnyg7zp0vam5-sbc-1.4
shrinking /nix/store/x1j9rcga92fkpll33hpfbnyg7zp0vam5-sbc-1.4/bin/sbcenc
shrinking /nix/store/x1j9rcga92fkpll33hpfbnyg7zp0vam5-sbc-1.4/bin/sbcdec
shrinking /nix/store/x1j9rcga92fkpll33hpfbnyg7zp0vam5-sbc-1.4/bin/sbcinfo
shrinking /nix/store/x1j9rcga92fkpll33hpfbnyg7zp0vam5-sbc-1.4/lib/libsbc.so.1.2.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x1j9rcga92fkpll33hpfbnyg7zp0vam5-sbc-1.4/lib  /nix/store/x1j9rcga92fkpll33hpfbnyg7zp0vam5-sbc-1.4/bin
patching script interpreter paths in /nix/store/x1j9rcga92fkpll33hpfbnyg7zp0vam5-sbc-1.4
checking for references to /build in /nix/store/x1j9rcga92fkpll33hpfbnyg7zp0vam5-sbc-1.4...
/nix/store/x1j9rcga92fkpll33hpfbnyg7zp0vam5-sbc-1.4
```
