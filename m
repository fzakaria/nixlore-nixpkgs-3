From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: fix darwin build
Date: Thu, 05 Jul 2018 08:29:18 +0000
Message-ID: <43062.c402645891@nixpkgs.nixlore.dev>
In-Reply-To: <43062@nixpkgs.nixlore.dev>
References: <43062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43062#issuecomment-402645891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43062&attempt_id=781a0664-63c9-4933-9c50-b1b6046e5766)

Attempted: poppler_utils

Partial log (click to expand)
```
gzipping man pages under /nix/store/nb31m2cq36s7pclm9vwyhlyklkapr5vr-poppler-utils-0.66.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nb31m2cq36s7pclm9vwyhlyklkapr5vr-poppler-utils-0.66.0/lib  /nix/store/nb31m2cq36s7pclm9vwyhlyklkapr5vr-poppler-utils-0.66.0/bin
patching script interpreter paths in /nix/store/nb31m2cq36s7pclm9vwyhlyklkapr5vr-poppler-utils-0.66.0
checking for references to /build in /nix/store/nb31m2cq36s7pclm9vwyhlyklkapr5vr-poppler-utils-0.66.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/d8irz70mnzgb1fkw7zfgmkgc8dw46pis-poppler-utils-0.66.0-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8irz70mnzgb1fkw7zfgmkgc8dw46pis-poppler-utils-0.66.0-dev/lib
patching script interpreter paths in /nix/store/d8irz70mnzgb1fkw7zfgmkgc8dw46pis-poppler-utils-0.66.0-dev
checking for references to /build in /nix/store/d8irz70mnzgb1fkw7zfgmkgc8dw46pis-poppler-utils-0.66.0-dev...
```
