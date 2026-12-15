From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots_0_20: 0.20.2 -> 0.20.3
Date: Tue, 15 Dec 2026 12:02:12 +0000
Message-ID: <602720.c7734212159@nixpkgs.nixlore.dev>
In-Reply-To: <602720@nixpkgs.nixlore.dev>
References: <602720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602720#issuecomment-7734212159
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602720`
Commit: `4c212b3e58f44f61c31a6911e8debab7889296dd`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- swayfx
- swayfx-unwrapped

  ✅ 40 packages built:

- cagebreak
- dwl
- labwc
- cage
- mango
- noctalia-greeter
- gamescope
- casilda
- opengamepadui
- nwg-panel
- phoc
- cambalache
- bottles-unwrapped
- nero-umu
- phrog
- phosh
- python313Packages.qtile
- python313Packages.qtile-extras
- rhine
- river
- river-channel
- river-classic
- python314Packages.qtile-extras
- python314Packages.qtile
- scenefx
- rivercarro
- sway
- sway-unwrapped
- scopebuddy
- tinywl
- sway-contrib.grimshot
- waybox
- wlprop
- wlroots_0_20
- wayvr
- umbriel
- python313Packages.qtile-bonsai
- python314Packages.qtile-bonsai
- phosh-mobile-settings
- bottles

---

swayfx-unwrapped
<pre>../sway/ipc-json.c:1145:17: error: enumeration value &#x27;LIBINPUT_CONFIG_SCROLL_CIRCULAR&#x27; not handled in switch [-Werror=switch]
 1145 |                 switch (libinput_device_config_scroll_get_method(device)) {
      |                 ^~~~~~
cc1: all warnings being treated as errors
[58/318] Compiling C object sway/sway.p/ipc-server.c.o
[59/318] Compiling C object sway/sway.p/desktop_layer_shell.c.o
[60/318] Compiling C object sway/sway.p/config.c.o
[61/318] Compiling C object sway/sway.p/desktop_launcher.c.o
[62/318] Compiling C object sway/sway.p/desktop_xdg_shell.c.o
[63/318] Compiling C object sway/sway.p/desktop_output.c.o
[64/318] Compiling C object sway/sway.p/input_seatop_move_floating.c.o
[65/318] Compiling C object sway/sway.p/input_input-manager.c.o
[66/318] Compiling C object sway/sway.p/input_seatop_down.c.o
[67/318] Compiling C object sway/sway.p/input_cursor.c.o
[68/318] Compiling C object sway/sway.p/input_keyboard.c.o
[69/318] Compiling C object sway/sway.p/input_seatop_move_tiling.c.o
[70/318] Compiling C object sway/sway.p/desktop_transaction.c.o
[71/318] Compiling C object sway/sway.p/input_seatop_default.c.o
[72/318] Compiling C object sway/sway.p/input_seat.c.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- swayfx
- swayfx-unwrapped

  ✅ 36 packages built:

- cage
- cagebreak
- dwl
- casilda
- labwc
- mango
- noctalia-greeter
- gamescope
- nwg-panel
- phoc
- cambalache
- phosh-mobile-settings
- phrog
- phosh
- python313Packages.qtile
- python313Packages.qtile-extras
- python313Packages.qtile-bonsai
- python314Packages.qtile-bonsai
- python314Packages.qtile
- python314Packages.qtile-extras
- rhine
- river
- river-channel
- scenefx
- river-classic
- sway
- scopebuddy
- sway-unwrapped
- tinywl
- rivercarro
- waybox
- umbriel
- wayvr
- wlroots_0_20
- wlprop
- sway-contrib.grimshot

---

swayfx-unwrapped
<pre>[38/318] Compiling C object sway/sway.p/animation_manager.c.o
[39/318] Compiling C object sway/sway.p/layer_criteria.c.o
[40/318] Compiling C object sway/sway.p/lock.c.o
[41/318] Compiling C object sway/sway.p/ipc-server.c.o
[42/318] Compiling C object sway/sway.p/ipc-json.c.o
FAILED: [code=1] sway/sway.p/ipc-json.c.o
gcc -Isway/sway.p -Isway -I../sway -Iinclude -I../include -Iprotocols -I/nix/store/r8bn0q4xpk7p8rdf6iy5q0pn73gmgq2h-cairo-1.18.6-dev/include/cairo -I/nix/store/qcq1888m8430f1d3jl6wr2lc0jjjgl2w-freetype-2.14.3-dev/include/freetype2 -I/nix/store/qcq1888m8430f1d3jl6wr2lc0jjjgl2w-freetype-2.14.3-dev/include -I/nix/store/0vfg52w30p80b08x3afyaq5kg0cpf6fv-libdrm-2.4.134-dev/include -I/nix/store/0vfg52w30p80b08x3afyaq5kg0cpf6fv-libdrm-2.4.134-dev/include/libdrm -I/nix/store/04mzqrcdqbx34zzyljzfgv1liijhsyhx-json-c-0.19-dev/include -I/nix/store/04mzqrcdqbx34zzyljzfgv1liijhsyhx-json-c-0.19-dev/include/json-c -I/nix/store/qcn7pg6ly8wrab75dfc5v3a6c7kvspv0-libevdev-1.14.0/include/libevdev-1.0/ -I/nix/store/vz8qgqc5r7af0lnyacclwvdjs997rnz2-libinput-1.32.0-dev/include -I/nix/store/l63jn957rry8sk3gzkv218pl06z8aij8-systemd-minimal-libs-262.2-dev/include -I/nix/store/y678f1qaps9mqad4lyasl3hjd10y9kx3-glib-2.90.1-dev/include -I/nix/store/y678f1qaps9mqad4lyasl3hjd10y9kx3-glib-2.90.1-dev/include/glib-2.0 -I/nix/store/x440g0f8rky5wg0aai6akpd7ij832rxm-glib-2.90.1/lib/glib-2.0/include -I/nix/store/qkqbsxpcc0yaigw5zpqmix5m3n8z4h3c-pango-1.58.2-dev/include/pango-1.0 -I/nix/store/l8ixql7nafdhp1g3n8iiipzpfzl0xy3p-harfbuzz-14.5.1-dev/include/harfbuzz -I/nix/store/h01wcbhpcmwyfdfm1w7fwbdj5isxy6ns-pcre2-10.49-dev/include -I/nix/store/kgpqkmvlag4fc5x5s6rpl0wfskvnvfz7-pixman-0.46.4/include/pixman-1 -I/nix/store/6s5fvrpp071zxx236bhyj370i0vysvmc-scenefx-0.5/include/scenefx-0.5 -I/nix/store/qs9higpnb3vz6k3f8s53qim3x0j9y9ga-wayland-1.26.0-dev/include -I/nix/store/xfbpb5pl1knx0mwqzg33k991k4by35sa-wlroots-0.20.3/include/wlroots-0.20 -I/nix/store/7fvg473ybyc1s6zyjx0z03jddzglrbwv-libxkbcommon-1.13.2-dev/include -I/nix/store/fqvmhn5mi7lf8r8ackd17iaapi7xdqd1-libxcb-1.17.0-dev/include -I/nix/store/4qlkawfh0104xlah2s62wk7crdb6afip-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Werror -std=c11 -DWLR_USE_UNSTABLE -D_POSIX_C_SOURCE=200809L -Wno-unused-parameter -Wno-unused-result -Wno-missing-braces -Wno-format-zero-length -Wundef -Wvla &#x27;-DSYSCONFDIR=&quot;/etc&quot;&#x27; &#x27;-DNIX_SYSCONFDIR=&quot;//nix/store/k0r5kxmfga5crh3jq4zb7ydic8j3mj1d-swayfx-unwrapped-0.6.1/etc&quot;&#x27; &#x27;-DSWAY_VERSION=&quot;0.6.1&quot;&#x27; &#x27;-DSWAY_ORIGINAL_VERSION=&quot;1.12.0&quot;&#x27; &#x27;-DSCENEFX_VERSION=&quot;0.5.0&quot;&#x27; -fmacro-prefix-map=../= -pthread -MD -MQ sway/sway.p/ipc-json.c.o -MF sway/sway.p/ipc-json.c.o.d -o sway/sway.p/ipc-json.c.o -c ../sway/ipc-json.c
../sway/ipc-json.c: In function &#x27;describe_libinput_device&#x27;:
../sway/ipc-json.c:1145:17: error: enumeration value &#x27;LIBINPUT_CONFIG_SCROLL_CIRCULAR&#x27; not handled in switch [-Werror=switch]
 1145 |                 switch (libinput_device_config_scroll_get_method(device)) {
      |                 ^~~~~~
cc1: all warnings being treated as errors
[43/318] Compiling C object sway/sway.p/scene_descriptor.c.o
[44/318] Compiling C object sway/sway.p/realtime.c.o
[45/318] Compiling C object sway/sway.p/commands.c.o
[46/318] Compiling C object sway/sway.p/main.c.o
[47/318] Compiling C object sway/sway.p/sway_text_node.c.o
[48/318] Compiling C object sway/sway.p/config.c.o
[49/318] Compiling C object sway/sway.p/server.c.o
ninja: build stopped: subcommand failed.</pre>
