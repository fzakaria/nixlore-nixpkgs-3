From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite{,-analyzer}: 2.23.1 -> 2.24.0
Date: Sun, 10 Jun 2018 17:39:58 +0000
Message-ID: <41780.c396067276@nixpkgs.nixlore.dev>
In-Reply-To: <41780@nixpkgs.nixlore.dev>
References: <41780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41780#issuecomment-396067276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41780&attempt_id=dbf33d36-ab87-43d1-bc29-b99c070a6133)

Attempted: sqlite, sqlite-analyzer

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/738pvp9f5902sm7w53f7phzr4sda2rfn-sqlite-analyzer-3.24.0
shrinking /nix/store/738pvp9f5902sm7w53f7phzr4sda2rfn-sqlite-analyzer-3.24.0/bin/sqlite3_analyzer
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/738pvp9f5902sm7w53f7phzr4sda2rfn-sqlite-analyzer-3.24.0/bin
patching script interpreter paths in /nix/store/738pvp9f5902sm7w53f7phzr4sda2rfn-sqlite-analyzer-3.24.0
checking for references to /build in /nix/store/738pvp9f5902sm7w53f7phzr4sda2rfn-sqlite-analyzer-3.24.0...
/nix/store/v52qh0g69d6nxq4vcb7bgps13fmyk6jw-sqlite-3.24.0-bin
/nix/store/738pvp9f5902sm7w53f7phzr4sda2rfn-sqlite-analyzer-3.24.0
```
