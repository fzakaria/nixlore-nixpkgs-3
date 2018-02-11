From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.3.2 -> 2.6
Date: Sun, 11 Feb 2018 10:36:03 +0000
Message-ID: <32799.c364741189@nixpkgs.nixlore.dev>
In-Reply-To: <32799@nixpkgs.nixlore.dev>
References: <32799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32799#issuecomment-364741189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32799&attempt_id=90eb1c68-df77-4e4d-946c-5c54376f2280)

Partial log (click to expand)
```
Successfully installed Mnemosyne-2.6
/build/Mnemosyne-2.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pgrdkqsh1hha6yvmxas66ffmks2ib13j-mnemosyne-2.6
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pgrdkqsh1hha6yvmxas66ffmks2ib13j-mnemosyne-2.6/lib  /nix/store/pgrdkqsh1hha6yvmxas66ffmks2ib13j-mnemosyne-2.6/bin
patching script interpreter paths in /nix/store/pgrdkqsh1hha6yvmxas66ffmks2ib13j-mnemosyne-2.6
checking for references to /build in /nix/store/pgrdkqsh1hha6yvmxas66ffmks2ib13j-mnemosyne-2.6...
wrapping `/nix/store/pgrdkqsh1hha6yvmxas66ffmks2ib13j-mnemosyne-2.6/bin/mnemosyne'...
/nix/store/pgrdkqsh1hha6yvmxas66ffmks2ib13j-mnemosyne-2.6
```
