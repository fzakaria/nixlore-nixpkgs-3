From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutemaze: 1.2.2 -> 1.2.3
Date: Wed, 06 Jun 2018 12:50:11 +0000
Message-ID: <41572.c395056711@nixpkgs.nixlore.dev>
In-Reply-To: <41572@nixpkgs.nixlore.dev>
References: <41572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41572#issuecomment-395056711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41572&attempt_id=d5194efe-4552-417b-a37f-29f9a41a56d7)

Attempted: cutemaze

Partial log (click to expand)
```
clang++ -stdlib=libc++ -o CuteMaze.app/Contents/MacOS/CuteMaze build/board.o build/cell.o build/locale_dialog.o build/main.o build/maze.o build/new_game_dialog.o build/path.o build/scores.o build/settings.o build/solver.o build/theme.o build/window.o build/qrc_icons.o build/qrc_theme.o build/qrc_preview.o build/moc_board.o build/moc_locale_dialog.o build/moc_new_game_dialog.o build/moc_scores.o build/moc_settings.o build/moc_window.o   -lQt5Svg -L/lib -framework DiskArbitration -framework IOKit -lQt5Widgets -lQt5Gui -lQt5Core -framework OpenGL -framework AGL
installing
install flags: SHELL=/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash install
make: Nothing to be done for 'install'.
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ymxbix0zwqn23c7zfgn576wczck55c5d-cutemaze-1.2.3
postPatchMkspecs
postPatchMkspecs
/nix/store/ymxbix0zwqn23c7zfgn576wczck55c5d-cutemaze-1.2.3
```
