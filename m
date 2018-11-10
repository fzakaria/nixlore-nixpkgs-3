From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: 4.0.1 -> 4.1.0
Date: Sat, 10 Nov 2018 08:07:17 +0000
Message-ID: <50143.c437566754@nixpkgs.nixlore.dev>
In-Reply-To: <50143@nixpkgs.nixlore.dev>
References: <50143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50143#issuecomment-437566754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50143&attempt_id=17b6abf3-6eff-4c90-99af-0b6f707cfa39)

Attempted: doitlive

Partial log (click to expand)
```
Successfully installed doitlive-4.1.0
/build/doitlive-4.1.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hkh7cfym3i994xgw7f058xs4452vrw8h-doitlive-4.1.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hkh7cfym3i994xgw7f058xs4452vrw8h-doitlive-4.1.0/lib  /nix/store/hkh7cfym3i994xgw7f058xs4452vrw8h-doitlive-4.1.0/bin
patching script interpreter paths in /nix/store/hkh7cfym3i994xgw7f058xs4452vrw8h-doitlive-4.1.0
checking for references to /build in /nix/store/hkh7cfym3i994xgw7f058xs4452vrw8h-doitlive-4.1.0...
wrapping `/nix/store/hkh7cfym3i994xgw7f058xs4452vrw8h-doitlive-4.1.0/bin/doitlive'...
/nix/store/hkh7cfym3i994xgw7f058xs4452vrw8h-doitlive-4.1.0
```
