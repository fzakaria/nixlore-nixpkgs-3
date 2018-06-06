From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20170329-3.1 -> 20180525-3.1
Date: Wed, 06 Jun 2018 08:51:16 +0000
Message-ID: <41550.c394993573@nixpkgs.nixlore.dev>
In-Reply-To: <41550@nixpkgs.nixlore.dev>
References: <41550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41550#issuecomment-394993573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41550&attempt_id=58d5e09c-33b4-486d-9fce-1fb92b443c96)

Attempted: libedit

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iijplgj7yqyfykh88qlrr7n3jbrh2pvf-libedit-20180525-3.1/lib
patching script interpreter paths in /nix/store/iijplgj7yqyfykh88qlrr7n3jbrh2pvf-libedit-20180525-3.1
checking for references to /build in /nix/store/iijplgj7yqyfykh88qlrr7n3jbrh2pvf-libedit-20180525-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/kasgkwbbvkl27hqw6qgqxzzcvqmi8cjx-libedit-20180525-3.1-dev
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kasgkwbbvkl27hqw6qgqxzzcvqmi8cjx-libedit-20180525-3.1-dev/lib
patching script interpreter paths in /nix/store/kasgkwbbvkl27hqw6qgqxzzcvqmi8cjx-libedit-20180525-3.1-dev
checking for references to /build in /nix/store/kasgkwbbvkl27hqw6qgqxzzcvqmi8cjx-libedit-20180525-3.1-dev...
/nix/store/iijplgj7yqyfykh88qlrr7n3jbrh2pvf-libedit-20180525-3.1
```
