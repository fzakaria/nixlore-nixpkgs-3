From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zathura won't build on unstable
Date: Fri, 28 Sep 2018 13:41:21 +0000
Message-ID: <47478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47478
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
[28/40] Compiling C object 'zathura@sta/zathura_synctex.c.o'.
FAILED: zathura@sta/zathura_synctex.c.o
/nix/store/lzh9rcw3rjvbaj7n3z4nzsvcz85k2p2m-gcc-wrapper-7.3.0/bin/cc -Izathura@sta -I. -I.. -I../ -Idata -I/nix/store/f6raam3phafpy23l3gak2mvk8gpvbky3-gtk+3-3.22.30-dev/include/gtk-3.0 -I/nix/store/cmp7yyigd8l4ix52dp3k0d1qqxxj46wj-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/hvsnfbafr9il3h6bwhb3l8dq9p9gp4vi-glib-2.56.0/lib/glib-2.0/include -I/nix/store/7a5n5xavg8rx1yill07gxd5nhwijmgj3-cairo-1.15.12-dev/include/cairo -I/nix/store/ay7h083ivv8dcw7l4x0w1xb85nxjhi55-freetype-2.9-dev/include/freetype2 -I/nix/store/ay7h083ivv8dcw7l4x0w1xb85nxjhi55-freetype-2.9-dev/include -I/nix/store/xglnyfivgr55wx765mc84v3msyb1mw88-pango-1.42.4-dev/include/pango-1.0 -I/nix/store/hczwzzhm6fgb690dl2cgcsh64rg9jkvg-gdk-pixbuf-2.36.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/y5rbsw4xj6kcnhjl9qfc6np32pbrgcsn-atk-2.28.1-dev/include/atk-1.0 -I/nix/store/3rgzymnavvn74jh0c1xgqdr7n77lx686-girara-0.3.0/include -I/nix/store/cmp7yyigd8l4ix52dp3k0d1qqxxj46wj-glib-2.56.0-dev/include/gio-unix-2.0/ -I/nix/store/6d2bmjmzsxw3gy7pgaiisqggab77bygz-sqlite-3.24.0-dev/include -I/nix/store/0g0g7iflpq6qx2h1v8ljasx6hwcpmgd3-texlive-bin-2018/include/synctex -I/nix/store/k5lf7i34gaqywhlr3qa0qcarb91khbpj-libseccomp-2.3.3-dev/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c11 -O3 -fPIC -pthread '-DGETTEXT_PACKAGE="zathura"' '-DLOCALEDIR="/nix/store/s32n1mm9058vjnlh33nbd95ab3asfri4-zathura-core-0.4.1/share/locale"' '-DZATHURA_PLUGINDIR="/nix/store/s32n1mm9058vjnlh33nbd95ab3asfri4-zathura-core-0.4.1/lib/zathura"' -D_DEFAULT_SOURCE -DWITH_SQLITE -DWITH_SYNCTEX -DWITH_MAGIC -DWITH_SECCOMP -Wall -Wextra -pedantic -Werror=implicit-function-declaration -Werror=vla -fvisibility=hidden  -MD -MQ 'zathura@sta/zathura_synctex.c.o' -MF 'zathura@sta/zathura_synctex.c.o.d' -o 'zathura@sta/zathura_synctex.c.o' -c ../zathura/synctex.c
In file included from ../zathura/synctex.c:8:0:
/nix/store/0g0g7iflpq6qx2h1v8ljasx6hwcpmgd3-texlive-bin-2018/include/synctex/synctex_parser.h:53:10: fatal error: synctex_version.h: No such file or directory
 #include "synctex_version.h"
          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.9, NixOS, 19.03.git.7df10f3 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(bart): `""`
 - channels(root): `"nixos-19.03pre153701.46651b82b87"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47478
