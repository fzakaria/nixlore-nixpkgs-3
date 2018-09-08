From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Adds patch for missing synctex header. (Fixes zathura build)
Date: Sat, 08 Sep 2018 20:36:06 +0000
Message-ID: <46376.c419671160@nixpkgs.nixlore.dev>
In-Reply-To: <46376@nixpkgs.nixlore.dev>
References: <46376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46376#issuecomment-419671160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46376&attempt_id=84a2f1dd-667e-45b3-a739-37c51480a760)

Attempted: texlive.bin.core

Partial log (click to expand)
```
shrinking /nix/store/h1a45gnn07rn87wkcz5zldxn8qb7jw4v-texlive-bin-2018/lib/libkpathsea.so.6.3.0
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h1a45gnn07rn87wkcz5zldxn8qb7jw4v-texlive-bin-2018/lib  /nix/store/h1a45gnn07rn87wkcz5zldxn8qb7jw4v-texlive-bin-2018/bin
patching script interpreter paths in /nix/store/h1a45gnn07rn87wkcz5zldxn8qb7jw4v-texlive-bin-2018
checking for references to /build in /nix/store/h1a45gnn07rn87wkcz5zldxn8qb7jw4v-texlive-bin-2018...
shrinking RPATHs of ELF executables and libraries in /nix/store/3wn51fph1477iw55ljr147q43f36hs3w-texlive-bin-2018-doc
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3wn51fph1477iw55ljr147q43f36hs3w-texlive-bin-2018-doc
checking for references to /build in /nix/store/3wn51fph1477iw55ljr147q43f36hs3w-texlive-bin-2018-doc...
/nix/store/h1a45gnn07rn87wkcz5zldxn8qb7jw4v-texlive-bin-2018
```
