From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: 4.0.0 -> 4.0.1
Date: Wed, 06 Jun 2018 05:31:14 +0000
Message-ID: <41527.c394945003@nixpkgs.nixlore.dev>
In-Reply-To: <41527@nixpkgs.nixlore.dev>
References: <41527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41527#issuecomment-394945003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41527&attempt_id=19961a32-8eb3-4adf-bcc9-010f19a12de1)

Attempted: qrencode

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x4nc06j45psqira239hr4vbwq6nw8ln8-qrencode-4.0.1
shrinking /nix/store/x4nc06j45psqira239hr4vbwq6nw8ln8-qrencode-4.0.1/bin/qrencode
shrinking /nix/store/x4nc06j45psqira239hr4vbwq6nw8ln8-qrencode-4.0.1/lib/libqrencode.so.4.0.1
gzipping man pages under /nix/store/x4nc06j45psqira239hr4vbwq6nw8ln8-qrencode-4.0.1/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x4nc06j45psqira239hr4vbwq6nw8ln8-qrencode-4.0.1/lib  /nix/store/x4nc06j45psqira239hr4vbwq6nw8ln8-qrencode-4.0.1/bin
patching script interpreter paths in /nix/store/x4nc06j45psqira239hr4vbwq6nw8ln8-qrencode-4.0.1
checking for references to /build in /nix/store/x4nc06j45psqira239hr4vbwq6nw8ln8-qrencode-4.0.1...
/nix/store/x4nc06j45psqira239hr4vbwq6nw8ln8-qrencode-4.0.1
```
