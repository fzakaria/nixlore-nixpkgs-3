From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: 4.0.1 -> 4.0.2
Date: Thu, 14 Jun 2018 06:34:01 +0000
Message-ID: <41969.c397186798@nixpkgs.nixlore.dev>
In-Reply-To: <41969@nixpkgs.nixlore.dev>
References: <41969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41969#issuecomment-397186798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41969&attempt_id=3f1db4f3-7402-433d-b896-265a1e9acf3e)

Attempted: qrencode

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rmka1qz982lcc3jvya6r984z2j8hi46k-qrencode-4.0.2
shrinking /nix/store/rmka1qz982lcc3jvya6r984z2j8hi46k-qrencode-4.0.2/bin/qrencode
shrinking /nix/store/rmka1qz982lcc3jvya6r984z2j8hi46k-qrencode-4.0.2/lib/libqrencode.so.4.0.2
gzipping man pages under /nix/store/rmka1qz982lcc3jvya6r984z2j8hi46k-qrencode-4.0.2/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rmka1qz982lcc3jvya6r984z2j8hi46k-qrencode-4.0.2/lib  /nix/store/rmka1qz982lcc3jvya6r984z2j8hi46k-qrencode-4.0.2/bin
patching script interpreter paths in /nix/store/rmka1qz982lcc3jvya6r984z2j8hi46k-qrencode-4.0.2
checking for references to /build in /nix/store/rmka1qz982lcc3jvya6r984z2j8hi46k-qrencode-4.0.2...
/nix/store/rmka1qz982lcc3jvya6r984z2j8hi46k-qrencode-4.0.2
```
