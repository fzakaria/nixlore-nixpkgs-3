From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutemaze: 1.2.3 -> 1.2.4
Date: Sun, 22 Jul 2018 03:01:46 +0000
Message-ID: <43946.c406837537@nixpkgs.nixlore.dev>
In-Reply-To: <43946@nixpkgs.nixlore.dev>
References: <43946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43946#issuecomment-406837537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43946&attempt_id=baa5ba8b-9c14-4c27-b921-dea06eb000bb)

Attempted: cutemaze

Partial log (click to expand)
```
clang++ -stdlib=libc++ -o CuteMaze.app/Contents/MacOS/CuteMaze build/board.o build/cell.o build/locale_dialog.o build/main.o build/maze.o build/new_game_dialog.o build/path.o build/scores.o build/settings.o build/solver.o build/theme.o build/window.o build/qrc_icons.o build/qrc_theme.o build/qrc_preview.o build/moc_board.o build/moc_locale_dialog.o build/moc_new_game_dialog.o build/moc_scores.o build/moc_settings.o build/moc_window.o   -lQt5Svg -L/lib -framework DiskArbitration -framework IOKit -lQt5Widgets -lQt5Gui -lQt5Core -framework OpenGL -framework AGL
installing
install flags: SHELL=/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/bash install
make: Nothing to be done for 'install'.
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3b0yppsqfd38i69hw23m29ibl8ywl34v-cutemaze-1.2.4
postPatchMkspecs
postPatchMkspecs
/nix/store/3b0yppsqfd38i69hw23m29ibl8ywl34v-cutemaze-1.2.4
```
