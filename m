From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutemaze: 1.2.1 -> 1.2.2
Date: Mon, 01 Jan 2018 20:20:27 +0000
Message-ID: <33291.r86068676@nixpkgs.nixlore.dev>
In-Reply-To: <33291@nixpkgs.nixlore.dev>
References: <33291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33291#pullrequestreview-86068676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
clang++ -stdlib=libc++ -o CuteMaze.app/Contents/MacOS/CuteMaze build/board.o build/cell.o build/locale_dialog.o build/main.o build/maze.o build/new_game_dialog.o build/path.o build/scores.o build/settings.o build/solver.o build/theme.o build/window.o build/qrc_icons.o build/qrc_theme.o build/qrc_preview.o build/moc_board.o build/moc_locale_dialog.o build/moc_new_game_dialog.o build/moc_scores.o build/moc_settings.o build/moc_window.o   -F/nix/store/wjsw8p6kab433ch2m9bhksdva0m9971g-qtsvg-5.9.3-dev/lib -F/nix/store/y59sdcdz2zh7805j9mkksqv2ma7z9ajv-qtbase-5.9.3-dev/lib -framework QtSvg -framework QtWidgets -F/lib -framework QtGui -framework QtCore -framework DiskArbitration -framework IOKit -framework OpenGL -framework AGL 
ld: warning: directory not found for option '-F/lib'
installing
install flags: install SHELL=/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/bash
make: Nothing to be done for 'install'.
post-installation fixup
patching script interpreter paths in /nix/store/z3j1sh9xafaxhh44c0qjm7isxsj6nxh4-cutemaze-1.2.2
postPatchMkspecs
postMoveQtStaticLibs
/nix/store/z3j1sh9xafaxhh44c0qjm7isxsj6nxh4-cutemaze-1.2.2
```
