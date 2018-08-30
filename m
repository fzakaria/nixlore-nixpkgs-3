From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix neovim PYTHONPATH handling
Date: Thu, 30 Aug 2018 07:39:41 +0000
Message-ID: <43388.c417221146@nixpkgs.nixlore.dev>
In-Reply-To: <43388@nixpkgs.nixlore.dev>
References: <43388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43388#issuecomment-417221146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43388&attempt_id=1b0eb444-2b85-4a87-992e-20c700d8bbf5)

Attempted: vimPlugins.ensime-vim, neovim-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/62ird20c2bgki2l2g866f173kns15qmj-neovim-qt-0.2.9
shrinking /nix/store/62ird20c2bgki2l2g866f173kns15qmj-neovim-qt-0.2.9/bin/.nvim-qt-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/62ird20c2bgki2l2g866f173kns15qmj-neovim-qt-0.2.9/bin
patching script interpreter paths in /nix/store/62ird20c2bgki2l2g866f173kns15qmj-neovim-qt-0.2.9
checking for references to /build in /nix/store/62ird20c2bgki2l2g866f173kns15qmj-neovim-qt-0.2.9...
postPatchMkspecs
/nix/store/m9qz81fbrx3k74n6330gxj62g0n1yd2b-vimplugin-ensime-vim-2018-04-21
/nix/store/62ird20c2bgki2l2g866f173kns15qmj-neovim-qt-0.2.9
```
