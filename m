From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: fix msgpack dependency, disable failing test, Darwin
Date: Sun, 19 Aug 2018 17:56:23 +0000
Message-ID: <45342.c414144189@nixpkgs.nixlore.dev>
In-Reply-To: <45342@nixpkgs.nixlore.dev>
References: <45342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45342#issuecomment-414144189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45342&attempt_id=d9a76f39-3d7c-43c6-949a-b39950f883e8)

Attempted: neovim-qt

Partial log (click to expand)
```
-- Installing: /nix/store/rj6kyf5wsib982vc57ii5xywdg4pz8gg-neovim-qt-0.2.8/bin/nvim-qt.app/Contents/Resources/runtime/doc
-- Installing: /nix/store/rj6kyf5wsib982vc57ii5xywdg4pz8gg-neovim-qt-0.2.8/bin/nvim-qt.app/Contents/Resources/runtime/doc/nvim_gui_shim.txt
-- Installing: /nix/store/rj6kyf5wsib982vc57ii5xywdg4pz8gg-neovim-qt-0.2.8/bin/nvim-qt.app/Contents/Resources/runtime/doc/tags
-- Installing: /nix/store/rj6kyf5wsib982vc57ii5xywdg4pz8gg-neovim-qt-0.2.8/bin/nvim-qt.app/Contents/Resources/neovim.icns
-- Installing: /nix/store/rj6kyf5wsib982vc57ii5xywdg4pz8gg-neovim-qt-0.2.8/bin/nvim-qt.app/Contents/Info.plist
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/rj6kyf5wsib982vc57ii5xywdg4pz8gg-neovim-qt-0.2.8
postPatchMkspecs
/nix/store/rj6kyf5wsib982vc57ii5xywdg4pz8gg-neovim-qt-0.2.8
```
