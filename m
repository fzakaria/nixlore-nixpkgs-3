From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrcpy: init at v1.2
Date: Tue, 31 Jul 2018 10:17:16 +0000
Message-ID: <44249.c409170537@nixpkgs.nixlore.dev>
In-Reply-To: <44249@nixpkgs.nixlore.dev>
References: <44249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44249#issuecomment-409170537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44249&attempt_id=1b3b3401-61ae-44a7-b857-1f8f2d6df282)

Attempted: scrcpy

Partial log (click to expand)
```
[0/1] Installing files.
Installing app/scrcpy to /nix/store/zqm4rhx5z625cp1cg7xrcx4rahpm0n2h-scrcpy-1.2/bin/scrcpy
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zqm4rhx5z625cp1cg7xrcx4rahpm0n2h-scrcpy-1.2
shrinking /nix/store/zqm4rhx5z625cp1cg7xrcx4rahpm0n2h-scrcpy-1.2/bin/.scrcpy-wrapped
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zqm4rhx5z625cp1cg7xrcx4rahpm0n2h-scrcpy-1.2/bin
patching script interpreter paths in /nix/store/zqm4rhx5z625cp1cg7xrcx4rahpm0n2h-scrcpy-1.2
checking for references to /build in /nix/store/zqm4rhx5z625cp1cg7xrcx4rahpm0n2h-scrcpy-1.2...
/nix/store/zqm4rhx5z625cp1cg7xrcx4rahpm0n2h-scrcpy-1.2
```
