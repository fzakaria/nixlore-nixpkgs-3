From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.8.2 -> 1.8.8
Date: Sat, 18 Aug 2018 12:18:44 +0000
Message-ID: <45224.c414054163@nixpkgs.nixlore.dev>
In-Reply-To: <45224@nixpkgs.nixlore.dev>
References: <45224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45224#issuecomment-414054163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45224&attempt_id=88a0af4c-8816-48f4-a400-3d3cb508a165)

Attempted: harfbuzz

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vx4q5nnzp4346c1mvmjb5l14v49idrzn-harfbuzz-1.8.8-dev
shrinking /nix/store/vx4q5nnzp4346c1mvmjb5l14v49idrzn-harfbuzz-1.8.8-dev/bin/hb-ot-shape-closure
shrinking /nix/store/vx4q5nnzp4346c1mvmjb5l14v49idrzn-harfbuzz-1.8.8-dev/bin/hb-subset
shrinking /nix/store/vx4q5nnzp4346c1mvmjb5l14v49idrzn-harfbuzz-1.8.8-dev/bin/hb-shape
shrinking /nix/store/vx4q5nnzp4346c1mvmjb5l14v49idrzn-harfbuzz-1.8.8-dev/bin/hb-view
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/vx4q5nnzp4346c1mvmjb5l14v49idrzn-harfbuzz-1.8.8-dev/lib  /nix/store/vx4q5nnzp4346c1mvmjb5l14v49idrzn-harfbuzz-1.8.8-dev/bin
patching script interpreter paths in /nix/store/vx4q5nnzp4346c1mvmjb5l14v49idrzn-harfbuzz-1.8.8-dev
checking for references to /build in /nix/store/vx4q5nnzp4346c1mvmjb5l14v49idrzn-harfbuzz-1.8.8-dev...
/nix/store/bfnx0116pi9h62sbjs3b8iv6g1lsbqkl-harfbuzz-1.8.8
```
