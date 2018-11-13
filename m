From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 05:50:53 +0000
Message-ID: <50293.c438145758@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438145758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=f92192b6-ba78-46d8-a706-920f7540fde7)

Attempted: jackmix, klick, mixxx, nova-filters, rhvoice, giv, mypaint, swift-im, bombono, mapnik, serf, pythonPackages.Nuitka, godot, hammer, toluapp, btanks, dxx-rebirth, endless-sky, globulation2, the-powder-toy, fceux, gpsd, mongodb, mariadb, lprof, a2jmidid, ams-lv2, ardour, fomp, guitarix, ingen, jalv, mda_lv2, non, patchage, hamster-time-tracker, kupfer, xiphos, xfce.xfce4-dockbarx-plugin, xfce.xfce4-namebar-plugin, clasp, aubio, lilv, lv2, lvtk, ntk, raul, sratom, suil, ganv, ndn-cxx, ns-3, serd, sord, termbox, wxmupen64plus, pflask, blockhash, glmark2, weighttp, stp, ingen

The following builds were skipped because they don't evaluate on x86_64-linux: pythonPackages.pyexiv2, dropbox, jackaudio

Partial log (click to expand)
```
          ^
[6/6] cshlib: build/src/namebar.c.1.o build/src/preferences.c.1.o build/src/theme.c.1.o -> build/libnamebar.so
Waf: Leaving directory `/build/source/build'
'build' finished successfully (1.220s)
glibPreInstallPhase
installing
install flags: gsettingsschemadir=/nix/store/g4h96wqq1rsasi7858vrqwx0hbqn0l3w-xfce4-namebar-plugin-0.3.1/share/gsettings-schemas/xfce4-namebar-plugin-0.3.1/glib-2.0/schemas/ install
No function gsettingsschemadir=/nix/store/g4h96wqq1rsasi7858vrqwx0hbqn0l3w-xfce4-namebar-plugin-0.3.1/share/gsettings-schemas/xfce4-namebar-plugin-0.3.1/glib-2.0/schemas/ defined in /build/source/wscript
builder for '/nix/store/845rbxkb3hx5f3lpbf98cv3sq93sj498-xfce4-namebar-plugin-0.3.1.drv' failed with exit code 1
error: build of '/nix/store/24dkx9qj8q4achnwfm3ffkj7zfvxj8nk-dxx-rebirth-0.59.100.drv', '/nix/store/2ff4f8ahp6pdnpq710vwdy0ivp1cr8xn-hamster-time-tracker-1.04.drv', '/nix/store/31621lwmhb329g9rrr5a03i9fgyzh3hn-xiphos-4.0.7.drv', '/nix/store/3y3vgczf87630q75sg0k9k92ip7zi2c2-mapnik-3.0.21.drv', '/nix/store/517lgagk3hm9fy5mzn13bwgi886df57v-ams-lv2-1.2.1.drv', '/nix/store/70qs092wm7d0nl7p0vz33zkir7kd212x-guitarix-0.37.3.drv', '/nix/store/845rbxkb3hx5f3lpbf98cv3sq93sj498-xfce4-namebar-plugin-0.3.1.drv', '/nix/store/8y4qf3ip966bijp4fj25wbbcgkmcjihq-xfce4-dockbarx-plugin-0.5-a2dcb66.drv', '/nix/store/90kzpfd5rfmrsv6sg1n2h0p9p1iimmnp-stp-2.2.0.drv', '/nix/store/a6n9am38a1kqc3byi2fkxqaqa6ddk0rl-swift-im-4.0.2.drv', '/nix/store/adygjwgcjhanf97m2i9sr6ymnfrjla1g-ingen-unstable-2017-07-22.drv', '/nix/store/c02yky9d7ah8rpisvmm9xkmi8jx5l9gg-ardour-5.12.drv', '/nix/store/lnp809ffpxjlvd1z0g4zankz6y9dcaqm-kupfer-319.drv', '/nix/store/vnaz6zxxsn8f12my4vknzkjds5cam8na-lvtk-1.2.0.drv' failed
```
