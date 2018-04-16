From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: build with vlc_qt5
Date: Mon, 16 Apr 2018 23:56:54 +0000
Message-ID: <39020.c381786208@nixpkgs.nixlore.dev>
In-Reply-To: <39020@nixpkgs.nixlore.dev>
References: <39020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39020#issuecomment-381786208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39020&attempt_id=75c9246f-f566-48d7-ac08-f4630464b8c8)

Attempted: cantata

Partial log (click to expand)
```
libtool: install: /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c .libs/libstream_out_mosaic_bridge_plugin.lai /nix/store/a5plz0p5wz8352h6cbqr497y4rn3p2rc-vlc-2.2.8/lib/vlc/plugins/stream_out/libstream_out_mosaic_bridge_plugin.la
libtool: install: warning: relinking `libstream_out_autodel_plugin.la'
libtool: install: (cd /build/vlc-2.2.8/modules/stream_out; /nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash /build/vlc-2.2.8/modules/stream_out/../../libtool  --silent --tag CC --mode=relink gcc -g -O2 -Wall -Wextra -Wsign-compare -Wundef -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Wmissing-prototypes -Wvolatile-register-var -Werror-implicit-function-declaration -pipe -fvisibility=hidden -O4 -fno-math-errno -funsafe-math-optimizations -fno-rounding-math -fno-signaling-nans -fcx-limited-range -funroll-loops -fomit-frame-pointer -avoid-version -module -export-symbols-regex "^vlc_entry" -shrext .so -no-undefined ../../compat/libcompat.la ../../src/libvlccore.la -rpath /nix/store/a5plz0p5wz8352h6cbqr497y4rn3p2rc-vlc-2.2.8/lib/vlc/plugins/stream_out -o libstream_out_autodel_plugin.la -rpath /nix/store/a5plz0p5wz8352h6cbqr497y4rn3p2rc-vlc-2.2.8/lib/vlc/plugins/stream_out libstream_out_autodel_plugin_la-autodel.lo )
libtool: install: /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c .libs/libstream_out_autodel_plugin.soT /nix/store/a5plz0p5wz8352h6cbqr497y4rn3p2rc-vlc-2.2.8/lib/vlc/plugins/stream_out/libstream_out_autodel_plugin.so
libtool: install: /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c .libs/libstream_out_autodel_plugin.lai /nix/store/a5plz0p5wz8352h6cbqr497y4rn3p2rc-vlc-2.2.8/lib/vlc/plugins/stream_out/libstream_out_autodel_plugin.la
libtool: install: warning: relinking `libstream_out_record_plugin.la'
libtool: install: (cd /build/vlc-2.2.8/modules/stream_out; /nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash /build/vlc-2.2.8/modules/stream_out/../../libtool  --silent --tag CC --mode=relink gcc -g -O2 -Wall -Wextra -Wsign-compare -Wundef -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Wmissing-prototypes -Wvolatile-register-var -Werror-implicit-function-declaration -pipe -fvisibility=hidden -O4 -fno-math-errno -funsafe-math-optimizations -fno-rounding-math -fno-signaling-nans -fcx-limited-range -funroll-loops -fomit-frame-pointer -avoid-version -module -export-symbols-regex "^vlc_entry" -shrext .so -no-undefined ../../compat/libcompat.la ../../src/libvlccore.la -rpath /nix/store/a5plz0p5wz8352h6cbqr497y4rn3p2rc-vlc-2.2.8/lib/vlc/plugins/stream_out -o libstream_out_record_plugin.la -rpath /nix/store/a5plz0p5wz8352h6cbqr497y4rn3p2rc-vlc-2.2.8/lib/vlc/plugins/stream_out libstream_out_record_plugin_la-record.lo )
building of '/nix/store/jj3k5j1mdrf50jswrm1i43j1ir3mxr46-vlc-2.2.8.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/3vxc9583r727z9jkvahyppyl3i663m66-cantata-2.2.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3vxc9583r727z9jkvahyppyl3i663m66-cantata-2.2.0.drv' failed
```
