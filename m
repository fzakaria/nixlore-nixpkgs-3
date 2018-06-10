From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite{,-analyzer}: 2.23.1 -> 2.24.0
Date: Sun, 10 Jun 2018 17:42:56 +0000
Message-ID: <41780.c396067499@nixpkgs.nixlore.dev>
In-Reply-To: <41780@nixpkgs.nixlore.dev>
References: <41780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41780#issuecomment-396067499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41780&attempt_id=ca7cd290-530b-4ff8-90ef-53597d593849)

Attempted: sqlite, sqlite-analyzer

Partial log (click to expand)
```
separating debug info from /nix/store/96s53rmhvd9r66mg2cc8s63myj1vd18b-sqlite-3.24.0/lib/libsqlite3.so.0.8.6 (build ID b1587f52c50e5fd699b71d8c47df8a4f6d48c4e6)
shrinking RPATHs of ELF executables and libraries in /nix/store/96s53rmhvd9r66mg2cc8s63myj1vd18b-sqlite-3.24.0
shrinking /nix/store/96s53rmhvd9r66mg2cc8s63myj1vd18b-sqlite-3.24.0/lib/libsqlite3.so.0.8.6
patching script interpreter paths in /nix/store/96s53rmhvd9r66mg2cc8s63myj1vd18b-sqlite-3.24.0
checking for references to /build in /nix/store/96s53rmhvd9r66mg2cc8s63myj1vd18b-sqlite-3.24.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/x08v2lmsy3rmxn6bhjbfnk8pci9pqhl4-sqlite-3.24.0-debug
patching script interpreter paths in /nix/store/x08v2lmsy3rmxn6bhjbfnk8pci9pqhl4-sqlite-3.24.0-debug
checking for references to /build in /nix/store/x08v2lmsy3rmxn6bhjbfnk8pci9pqhl4-sqlite-3.24.0-debug...
/nix/store/sv6vwjyly192hfvrj7ac24hqw9s1bxw7-sqlite-3.24.0-bin
/nix/store/rf83jc45icm69b5s0vmy1d3c4licdcrf-sqlite-analyzer-3.24.0
```
