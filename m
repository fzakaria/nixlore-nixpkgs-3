From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: fix msgpack dependency, disable failing test, Darwin
Date: Sun, 19 Aug 2018 17:55:53 +0000
Message-ID: <45342.c414144155@nixpkgs.nixlore.dev>
In-Reply-To: <45342@nixpkgs.nixlore.dev>
References: <45342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45342#issuecomment-414144155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45342&attempt_id=a4e7107f-bed5-4957-b3a3-63633a026910)

Attempted: neovim-qt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/agmx61sxcrcd5252pyh97llxsvm7qm1c-neovim-qt-0.2.8
shrinking /nix/store/agmx61sxcrcd5252pyh97llxsvm7qm1c-neovim-qt-0.2.8/bin/.nvim-qt-wrapped
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/agmx61sxcrcd5252pyh97llxsvm7qm1c-neovim-qt-0.2.8/bin
patching script interpreter paths in /nix/store/agmx61sxcrcd5252pyh97llxsvm7qm1c-neovim-qt-0.2.8
checking for references to /build in /nix/store/agmx61sxcrcd5252pyh97llxsvm7qm1c-neovim-qt-0.2.8...
postPatchMkspecs
/nix/store/agmx61sxcrcd5252pyh97llxsvm7qm1c-neovim-qt-0.2.8
```
