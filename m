From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.14.25 -> 22.4.1
Date: Sat, 31 Oct 2026 14:06:54 +0000
Message-ID: <487871.c6544434843@nixpkgs.nixlore.dev>
In-Reply-To: <487871@nixpkgs.nixlore.dev>
References: <487871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487871#issuecomment-6544434843
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031140654.Ubn-lGgfOVNl9X0vlFNMKgPnOz1rkrKuqIzikGf9GAk@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 487871`
Commit: [`ef38190193c334330e46e2a8cafb9f2951f78a7d`](https://github.com/NixOS/nixpkgs/commit/ef38190193c334330e46e2a8cafb9f2951f78a7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef38190193c334330e46e2a8cafb9f2951f78a7d..pull/487871/head))
Merge: [`35a4eda6492c3a1dc6592f1b28fac6ed9abc429a`](https://github.com/NixOS/nixpkgs/commit/35a4eda6492c3a1dc6592f1b28fac6ed9abc429a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41202925963/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxrxjglkxqcm0h93hx0l197yj9pa9kay-jami-20260917.0 \
  /nix/store/88apw3jsgi9zn7rgf1rmgz095bfmaygf-mpd-0.24.17-doc \
  /nix/store/x3bq9v4ydjc482kiv617nc2gc2x40k88-mpd-0.24.17 \
  /nix/store/nyp6nlhjdwdrgdrhprbknicp52vd20ij-mpd-0.24.17 \
  /nix/store/200cx25pnb6hjd4jhk7cnk3qzb1gz8ck-amule-web-3.1.0 \
  /nix/store/fpinp5jhr37ziy5ijf6qf442k0v4s4nc-amule-3.1.0 \
  /nix/store/v5vzldxjqvjq9vmx5c5gqzf2sli5cl0w-libupnp-22.1.8 \
  /nix/store/kva6myvx1pya21rmw0l281d1ivqrsx1q-amule-gui-3.1.0 \
  /nix/store/lc9m86mk1i386nfd4j5ilpl0wlf2ja45-amule-cmd-3.1.0 \
  /nix/store/2r04s87sj5kb3chqrfzlxj328xqx8dh6-libupnp-22.1.8-dev \
  /nix/store/sy9fhxdc924kb8lybawn156d2iiqvdqg-mpd-0.24.17-man \
  /nix/store/k0nkq8p78yq4fbjylw8qpb7r3d0hsdgw-mpd-0.24.17-doc \
  /nix/store/ipv229h4gc9wr5a4nm7l32fdd4nznf5q-amule-daemon-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f4dh666nbpx6h0dq72ai2lah7ni24w83-libupnp-22.1.8-dev \
  /nix/store/5609f54zsz555r4l5lm2bg0icncw430j-mpd-0.24.17 \
  /nix/store/h3lvp3zqw144hiafh1zwmsf9w3gxcm6x-libupnp-22.1.8 \
  /nix/store/wgi52kj56p74ykdn7wim1m8zncnwc6k7-mpd-0.24.17-doc \
  /nix/store/zrq47vx1jwn8nxfhqllfr807f6xsh4q5-amule-gui-3.1.0 \
  /nix/store/gaa912yg5ffjfa37r1padrip6wmx8x7n-amule-daemon-3.1.0 \
  /nix/store/3f8jmqx90s2ilzqm9wb6lahajvmcjkc5-amule-web-3.1.0 \
  /nix/store/6hn0qm88fjz5rb7wgayv38202v0vnv6p-mpd-0.24.17 \
  /nix/store/zdydlls0a5jmnl6xx3vpp1syq3jm3xkf-amule-cmd-3.1.0 \
  /nix/store/p307anxq9ja5sjpvihhj24zj67k2hf7p-amule-3.1.0 \
  /nix/store/ig1n12hdypmba29b7yx6kp7ff48nis19-mpd-0.24.17-man \
  /nix/store/fp0cnnb7zrm46hfv1ry7l7hi2pqm2v2l-jami-20260917.0 \
  /nix/store/cfmqa54xdcc18qvchj920mqmyn1i5dcx-mpd-0.24.17-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gwb1240bpq6bjy9y6akzz39sw2bspya3-amule-web-3.1.0 \
  /nix/store/5nbcs0np7b1rnxliiagxqal7pl10ds3j-mpd-0.24.17 \
  /nix/store/0frp0axbp3fvilhc9gry5ybv5pjpfsik-amule-cmd-3.1.0 \
  /nix/store/rkd1c4rqh1cijigflxlbv6vz6684pmj9-mpd-0.24.17-doc \
  /nix/store/3nb1bir94pnhmnv9ida1q8rq1gbflb9v-amule-daemon-3.1.0 \
  /nix/store/syvsgz170ii2r7qnlcm69hmgyv9nd68l-amule-gui-3.1.0 \
  /nix/store/3h70dyg71q8h4lshh5kgwag5n4g6s5rh-mpd-0.24.17 \
  /nix/store/h08rkc02p7rhdzk99mydn6pgkxzgga2b-mpd-0.24.17-doc \
  /nix/store/vf9ckgxzwyld2fg7ncp2zndh5vgd5ack-libupnp-22.1.8-dev \
  /nix/store/n4bmshmqcb8y7sz2lvj7ihm74b1kwdhk-amule-3.1.0 \
  /nix/store/w7cwbkzvkl7i5ir5fdnw285zkgxpc56w-libupnp-22.1.8 \
  /nix/store/pi7khy8l1ldvb30m52xp8q43fqv4vz2v-mpd-0.24.17-man
```
---
### `x86_64-linux`

  :x: 84 packages failed to build:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gerbera
- cantata
- gopro-tool
- gmrender-resurrect
- kdePackages.kasts
- kdePackages.phonon-vlc
- kdePackages.elisa
- libvlc
- libvlcpp
- megaglest
- mfaomp
- kphotoalbum
- obs-studio
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- python313Packages.python-vlc
- python314Packages.python-vlc
- reaper
- vlc
- vlc-bittorrent
- castero
- xarcan
- obs-studio-plugins.obs-vkcapture

  :white_check_mark: 9 packages built:

- amule-cmd
- amule-gui
- amule-web
- amule
- amule-daemon
- jami
- libupnp
- mpd-small
- mpd

---
### `aarch64-linux`

  :x: 82 packages failed to build:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gerbera
- gmrender-resurrect
- gopro-tool
- cantata
- kdePackages.kasts
- kdePackages.phonon-vlc
- kphotoalbum
- libvlc
- libvlcpp
- megaglest
- mfaomp
- kdePackages.elisa
- obs-studio
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.obs-source-record
- pipeworld-wrapped
- prio-wrapped
- pympress
- castero
- python314Packages.python-vlc
- obs-studio-plugins.wlrobs
- vlc
- reaper
- xarcan
- vlc-bittorrent
- python313Packages.python-vlc

  :white_check_mark: 9 packages built:

- amule-cmd
- amule-gui
- amule-daemon
- amule-web
- amule
- jami
- libupnp
- mpd
- mpd-small

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- amule
- amule-cmd
- amule-daemon
- amule-gui
- amule-web
- libupnp
- mpd
- mpd-small
