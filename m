From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5.dolphin: QPixmap problem
Date: Fri, 15 Jan 2016 20:00:51 +0000
Message-ID: <11556.c172070039@nixpkgs.nixlore.dev>
In-Reply-To: <11556@nixpkgs.nixlore.dev>
References: <11556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11556#issuecomment-172070039
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ readlink -f /nix/store/p463m1cpj6w4ix5jksc92mhfzzhdms7s-system-path/share/icons
/nix/store/p463m1cpj6w4ix5jksc92mhfzzhdms7s-system-path/share/icons
$ ls -al /nix/store/p463m1cpj6w4ix5jksc92mhfzzhdms7s-system-path/share/icons
insgesamt 360
dr-xr-xr-x  4 root nixbld 4096  1. Jan 1970  ./
dr-xr-xr-x 59 root nixbld 4096  1. Jan 1970  ../
lrwxrwxrwx  1 root nixbld   88  1. Jan 1970  base_app.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/base_app.ico
lrwxrwxrwx  1 root nixbld   82  1. Jan 1970  breeze -> /nix/store/rk5fra32mh8rxavvq32j0llvac2p6mh1-breeze-icons-5.18.0/share/icons/breeze/
lrwxrwxrwx  1 root nixbld   83  1. Jan 1970  breeze_cursors -> /nix/store/f7s39ss6m9ccr6dp300cj3vsmn5y1j9w-breeze-5.5.3/share/icons/breeze_cursors/
lrwxrwxrwx  1 root nixbld   87  1. Jan 1970  breeze-dark -> /nix/store/rk5fra32mh8rxavvq32j0llvac2p6mh1-breeze-icons-5.18.0/share/icons/breeze-dark/
lrwxrwxrwx  1 root nixbld   80  1. Jan 1970  Breeze_Snow -> /nix/store/f7s39ss6m9ccr6dp300cj3vsmn5y1j9w-breeze-5.5.3/share/icons/Breeze_Snow/
lrwxrwxrwx  1 root nixbld   88  1. Jan 1970  calc_app.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/calc_app.ico
lrwxrwxrwx  1 root nixbld   89  1. Jan 1970  database.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/database.icns
lrwxrwxrwx  1 root nixbld   88  1. Jan 1970  database.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/database.ico
lrwxrwxrwx  1 root nixbld   88  1. Jan 1970  draw_app.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/draw_app.ico
lrwxrwxrwx  1 root nixbld   88  1. Jan 1970  drawing.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/drawing.icns
lrwxrwxrwx  1 root nixbld   87  1. Jan 1970  drawing.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/drawing.ico
lrwxrwxrwx  1 root nixbld   97  1. Jan 1970  drawing-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/drawing-template.icns
lrwxrwxrwx  1 root nixbld   96  1. Jan 1970  drawing-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/drawing-template.ico
lrwxrwxrwx  1 root nixbld   95  1. Jan 1970  empty-document.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/empty-document.icns
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  empty-document.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/empty-document.ico
lrwxrwxrwx  1 root nixbld   95  1. Jan 1970  empty-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/empty-template.icns
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  empty-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/empty-template.ico
lrwxrwxrwx  1 root nixbld   90  1. Jan 1970  extension.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/extension.icns
lrwxrwxrwx  1 root nixbld   88  1. Jan 1970  formula.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/formula.icns
lrwxrwxrwx  1 root nixbld   87  1. Jan 1970  formula.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/formula.ico
dr-xr-xr-x 15 root nixbld 4096  1. Jan 1970  hicolor/
lrwxrwxrwx  1 root nixbld   91  1. Jan 1970  impress_app.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/impress_app.ico
lrwxrwxrwx  1 root nixbld   80  1. Jan 1970  KDE_Classic -> /nix/store/jvf3w6b9ss79v3scshgmwwf9xs90jz77-oxygen-5.5.3/share/icons/KDE_Classic/
lrwxrwxrwx  1 root nixbld   83  1. Jan 1970  locolor -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/locolor/
lrwxrwxrwx  1 root nixbld   85  1. Jan 1970  main.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/main.icns
lrwxrwxrwx  1 root nixbld   96  1. Jan 1970  master-document.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/master-document.icns
lrwxrwxrwx  1 root nixbld   95  1. Jan 1970  master-document.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/master-document.ico
lrwxrwxrwx  1 root nixbld   88  1. Jan 1970  math_app.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/math_app.ico
lrwxrwxrwx  1 root nixbld   80  1. Jan 1970  mumble.svg -> /nix/store/q3sz0i0g6r1fxmapi5prdgy51zjhg0p3-mumble-1.2.10/share/icons/mumble.svg
lrwxrwxrwx  1 root nixbld   95  1. Jan 1970  oasis-database.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-database.icns
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  oasis-database.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-database.ico
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  oasis-drawing.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-drawing.icns
lrwxrwxrwx  1 root nixbld   93  1. Jan 1970  oasis-drawing.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-drawing.ico
lrwxrwxrwx  1 root nixbld  103  1. Jan 1970  oasis-drawing-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-drawing-template.icns
lrwxrwxrwx  1 root nixbld  102  1. Jan 1970  oasis-drawing-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-drawing-template.ico
lrwxrwxrwx  1 root nixbld  101  1. Jan 1970  oasis-empty-document.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-empty-document.icns
lrwxrwxrwx  1 root nixbld  100  1. Jan 1970  oasis-empty-document.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-empty-document.ico
lrwxrwxrwx  1 root nixbld  101  1. Jan 1970  oasis-empty-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-empty-template.icns
lrwxrwxrwx  1 root nixbld  100  1. Jan 1970  oasis-empty-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-empty-template.ico
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  oasis-formula.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-formula.icns
lrwxrwxrwx  1 root nixbld   93  1. Jan 1970  oasis-formula.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-formula.ico
lrwxrwxrwx  1 root nixbld  102  1. Jan 1970  oasis-master-document.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-master-document.icns
lrwxrwxrwx  1 root nixbld  101  1. Jan 1970  oasis-master-document.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-master-document.ico
lrwxrwxrwx  1 root nixbld  111  1. Jan 1970  oasis-master-document-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-master-document-template.icns
lrwxrwxrwx  1 root nixbld   99  1. Jan 1970  oasis-presentation.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-presentation.icns
lrwxrwxrwx  1 root nixbld   98  1. Jan 1970  oasis-presentation.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-presentation.ico
lrwxrwxrwx  1 root nixbld  108  1. Jan 1970  oasis-presentation-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-presentation-template.icns
lrwxrwxrwx  1 root nixbld  107  1. Jan 1970  oasis-presentation-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-presentation-template.ico
lrwxrwxrwx  1 root nixbld   98  1. Jan 1970  oasis-spreadsheet.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-spreadsheet.icns
lrwxrwxrwx  1 root nixbld   97  1. Jan 1970  oasis-spreadsheet.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-spreadsheet.ico
lrwxrwxrwx  1 root nixbld  107  1. Jan 1970  oasis-spreadsheet-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-spreadsheet-template.icns
lrwxrwxrwx  1 root nixbld  106  1. Jan 1970  oasis-spreadsheet-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-spreadsheet-template.ico
lrwxrwxrwx  1 root nixbld   91  1. Jan 1970  oasis-text.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-text.icns
lrwxrwxrwx  1 root nixbld   90  1. Jan 1970  oasis-text.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-text.ico
lrwxrwxrwx  1 root nixbld  100  1. Jan 1970  oasis-text-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-text-template.icns
lrwxrwxrwx  1 root nixbld   99  1. Jan 1970  oasis-text-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-text-template.ico
lrwxrwxrwx  1 root nixbld   99  1. Jan 1970  oasis-web-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-web-template.icns
lrwxrwxrwx  1 root nixbld   98  1. Jan 1970  oasis-web-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oasis-web-template.ico
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  ooo3_base_app.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/ooo3_base_app.icns
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  ooo3_calc_app.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/ooo3_calc_app.icns
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  ooo3_draw_app.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/ooo3_draw_app.icns
lrwxrwxrwx  1 root nixbld   97  1. Jan 1970  ooo3_impress_app.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/ooo3_impress_app.icns
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  ooo3_main_app.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/ooo3_main_app.icns
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  ooo3_math_app.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/ooo3_math_app.icns
lrwxrwxrwx  1 root nixbld   90  1. Jan 1970  ooo3_open.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/ooo3_open.icns
lrwxrwxrwx  1 root nixbld   96  1. Jan 1970  ooo3_writer_app.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/ooo3_writer_app.icns
lrwxrwxrwx  1 root nixbld   84  1. Jan 1970  open.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/open.ico
lrwxrwxrwx  1 root nixbld   93  1. Jan 1970  oxt-extension.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/oxt-extension.ico
dr-xr-xr-x  6 root nixbld 4096  1. Jan 1970  oxygen/
lrwxrwxrwx  1 root nixbld   81  1. Jan 1970  Oxygen_Black -> /nix/store/jvf3w6b9ss79v3scshgmwwf9xs90jz77-oxygen-5.5.3/share/icons/Oxygen_Black/
lrwxrwxrwx  1 root nixbld   80  1. Jan 1970  Oxygen_Blue -> /nix/store/jvf3w6b9ss79v3scshgmwwf9xs90jz77-oxygen-5.5.3/share/icons/Oxygen_Blue/
lrwxrwxrwx  1 root nixbld   81  1. Jan 1970  Oxygen_White -> /nix/store/jvf3w6b9ss79v3scshgmwwf9xs90jz77-oxygen-5.5.3/share/icons/Oxygen_White/
lrwxrwxrwx  1 root nixbld   82  1. Jan 1970  Oxygen_Yellow -> /nix/store/jvf3w6b9ss79v3scshgmwwf9xs90jz77-oxygen-5.5.3/share/icons/Oxygen_Yellow/
lrwxrwxrwx  1 root nixbld   80  1. Jan 1970  Oxygen_Zion -> /nix/store/jvf3w6b9ss79v3scshgmwwf9xs90jz77-oxygen-5.5.3/share/icons/Oxygen_Zion/
lrwxrwxrwx  1 root nixbld   93  1. Jan 1970  presentation.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/presentation.icns
lrwxrwxrwx  1 root nixbld   92  1. Jan 1970  presentation.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/presentation.ico
lrwxrwxrwx  1 root nixbld  102  1. Jan 1970  presentation-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/presentation-template.icns
lrwxrwxrwx  1 root nixbld  101  1. Jan 1970  presentation-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/presentation-template.ico
lrwxrwxrwx  1 root nixbld   87  1. Jan 1970  soffice.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/soffice.ico
lrwxrwxrwx  1 root nixbld   92  1. Jan 1970  spreadsheet.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/spreadsheet.icns
lrwxrwxrwx  1 root nixbld   91  1. Jan 1970  spreadsheet.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/spreadsheet.ico
lrwxrwxrwx  1 root nixbld  101  1. Jan 1970  spreadsheet-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/spreadsheet-template.icns
lrwxrwxrwx  1 root nixbld  100  1. Jan 1970  spreadsheet-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/spreadsheet-template.ico
lrwxrwxrwx  1 root nixbld   85  1. Jan 1970  text.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/text.icns
lrwxrwxrwx  1 root nixbld   84  1. Jan 1970  text.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/text.ico
lrwxrwxrwx  1 root nixbld   94  1. Jan 1970  text-template.icns -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/text-template.icns
lrwxrwxrwx  1 root nixbld   93  1. Jan 1970  text-template.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/text-template.ico
lrwxrwxrwx  1 root nixbld   90  1. Jan 1970  writer_app.ico -> /nix/store/5ari0qsgvg2jlc2zg7n2ymsifcbrsw7h-libreoffice-5.0.4.2/share/icons/writer_app.ico
```
