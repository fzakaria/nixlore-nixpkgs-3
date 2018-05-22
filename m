From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tree: init at 0.18.0
Date: Tue, 22 May 2018 17:58:17 +0000
Message-ID: <40924.c391084230@nixpkgs.nixlore.dev>
In-Reply-To: <40924@nixpkgs.nixlore.dev>
References: <40924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40924#issuecomment-391084230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40924&attempt_id=9a10bfa9-4db2-409e-b302-405b52c2024f)

Attempted: cargo-tree

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5adjbp0ja10dbwpqcs3c5r0q8yqsaihj-cargo-tree-0.18.0
shrinking /nix/store/5adjbp0ja10dbwpqcs3c5r0q8yqsaihj-cargo-tree-0.18.0/bin/cargo-tree
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5adjbp0ja10dbwpqcs3c5r0q8yqsaihj-cargo-tree-0.18.0/bin
patching script interpreter paths in /nix/store/5adjbp0ja10dbwpqcs3c5r0q8yqsaihj-cargo-tree-0.18.0
checking for references to /build in /nix/store/5adjbp0ja10dbwpqcs3c5r0q8yqsaihj-cargo-tree-0.18.0...
/nix/store/5adjbp0ja10dbwpqcs3c5r0q8yqsaihj-cargo-tree-0.18.0
```
