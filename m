From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-qml: init at 2018-07-22
Date: Sun, 19 Aug 2018 11:14:37 +0000
Message-ID: <45310.c414120440@nixpkgs.nixlore.dev>
In-Reply-To: <45310@nixpkgs.nixlore.dev>
References: <45310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45310#issuecomment-414120440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45310&attempt_id=3002c1e6-6d6c-4b97-813a-1807d7bded99)

Attempted: vimPlugins.vim-qml

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qc8i0plhd39bsljxgk418qvdsb7s01q8-vimplugin-vim-qml-2018-07-22
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qc8i0plhd39bsljxgk418qvdsb7s01q8-vimplugin-vim-qml-2018-07-22
/nix/store/qc8i0plhd39bsljxgk418qvdsb7s01q8-vimplugin-vim-qml-2018-07-22/share/vim-plugins/vim-qml/bin/update_contributors.sh: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qc8i0plhd39bsljxgk418qvdsb7s01q8-vimplugin-vim-qml-2018-07-22...
/nix/store/qc8i0plhd39bsljxgk418qvdsb7s01q8-vimplugin-vim-qml-2018-07-22
```
