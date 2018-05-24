From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 0.1.1 -> 0.1.2
Date: Thu, 24 May 2018 07:22:28 +0000
Message-ID: <41002.c391615262@nixpkgs.nixlore.dev>
In-Reply-To: <41002@nixpkgs.nixlore.dev>
References: <41002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41002#issuecomment-391615262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41002&attempt_id=6917e143-8e43-41bd-bc1b-4066d567ce97)

Attempted: nix-du

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g5v386ywfl9a597np6k5hwfx7akiigf9-nix-du-0.1.2
shrinking /nix/store/g5v386ywfl9a597np6k5hwfx7akiigf9-nix-du-0.1.2/bin/nix-du
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5v386ywfl9a597np6k5hwfx7akiigf9-nix-du-0.1.2/bin
patching script interpreter paths in /nix/store/g5v386ywfl9a597np6k5hwfx7akiigf9-nix-du-0.1.2
checking for references to /build in /nix/store/g5v386ywfl9a597np6k5hwfx7akiigf9-nix-du-0.1.2...
/nix/store/g5v386ywfl9a597np6k5hwfx7akiigf9-nix-du-0.1.2
```
