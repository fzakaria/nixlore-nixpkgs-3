From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.emacs-libvterm: init at unstable-2017-11-24
Date: Wed, 16 May 2018 06:17:50 +0000
Message-ID: <40583.c389407260@nixpkgs.nixlore.dev>
In-Reply-To: <40583@nixpkgs.nixlore.dev>
References: <40583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40583#issuecomment-389407260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40583&attempt_id=90d6fa4e-3383-42fd-b1aa-3bd66fe5915e)

Attempted: libvterm-neovim

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zsbqqc3a8a95y9j9wbxhmcakzgxdnibb-neovim-libvterm-2017-11-05
shrinking /nix/store/zsbqqc3a8a95y9j9wbxhmcakzgxdnibb-neovim-libvterm-2017-11-05/bin/vterm-dump
shrinking /nix/store/zsbqqc3a8a95y9j9wbxhmcakzgxdnibb-neovim-libvterm-2017-11-05/bin/vterm-ctrl
shrinking /nix/store/zsbqqc3a8a95y9j9wbxhmcakzgxdnibb-neovim-libvterm-2017-11-05/bin/unterm
shrinking /nix/store/zsbqqc3a8a95y9j9wbxhmcakzgxdnibb-neovim-libvterm-2017-11-05/lib/libvterm.so.0.0.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zsbqqc3a8a95y9j9wbxhmcakzgxdnibb-neovim-libvterm-2017-11-05/lib  /nix/store/zsbqqc3a8a95y9j9wbxhmcakzgxdnibb-neovim-libvterm-2017-11-05/bin
patching script interpreter paths in /nix/store/zsbqqc3a8a95y9j9wbxhmcakzgxdnibb-neovim-libvterm-2017-11-05
checking for references to /build in /nix/store/zsbqqc3a8a95y9j9wbxhmcakzgxdnibb-neovim-libvterm-2017-11-05...
/nix/store/zsbqqc3a8a95y9j9wbxhmcakzgxdnibb-neovim-libvterm-2017-11-05
```
