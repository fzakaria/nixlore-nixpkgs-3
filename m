From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix neovim PYTHONPATH handling
Date: Thu, 30 Aug 2018 07:35:52 +0000
Message-ID: <43388.c417220110@nixpkgs.nixlore.dev>
In-Reply-To: <43388@nixpkgs.nixlore.dev>
References: <43388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43388#issuecomment-417220110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43388&attempt_id=9560f419-375a-4a11-8005-857ca3b9e58d)

Attempted: vimPlugins.ensime-vim, neovim-qt

Partial log (click to expand)
```
-- Installing: /nix/store/5gbxqi5lqxkv4srr9qx62a38l43jsk7q-neovim-qt-0.2.9/bin/nvim-qt.app/Contents/Resources/runtime/doc/nvim_gui_shim.txt
-- Installing: /nix/store/5gbxqi5lqxkv4srr9qx62a38l43jsk7q-neovim-qt-0.2.9/bin/nvim-qt.app/Contents/Resources/runtime/doc/tags
-- Installing: /nix/store/5gbxqi5lqxkv4srr9qx62a38l43jsk7q-neovim-qt-0.2.9/bin/nvim-qt.app/Contents/Resources/neovim.icns
-- Installing: /nix/store/5gbxqi5lqxkv4srr9qx62a38l43jsk7q-neovim-qt-0.2.9/bin/nvim-qt.app/Contents/Info.plist
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5gbxqi5lqxkv4srr9qx62a38l43jsk7q-neovim-qt-0.2.9
postPatchMkspecs
/nix/store/ignjgbp7yypzvxz3iq6g4wrdj43i3fqs-vimplugin-ensime-vim-2018-04-21
/nix/store/5gbxqi5lqxkv4srr9qx62a38l43jsk7q-neovim-qt-0.2.9
```
