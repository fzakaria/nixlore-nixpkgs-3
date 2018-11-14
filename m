From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 14 Nov 2018 03:34:42 +0000
Message-ID: <50293.c438525807@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438525807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=8a716730-bab9-4032-b3bc-882d757bb3ab)

Attempted: jackmix, klick, mixxx, nova-filters, rhvoice, giv, mypaint, swift-im, bombono, mapnik, serf, pythonPackages.Nuitka, godot, hammer, toluapp, btanks, dxx-rebirth, endless-sky, globulation2, the-powder-toy, fceux, gpsd, mongodb, mariadb, lprof, a2jmidid, ams-lv2, ardour, fomp, guitarix, ingen, jalv, mda_lv2, non, patchage, hamster-time-tracker, kupfer, xiphos, xfce.xfce4-dockbarx-plugin, xfce.xfce4-namebar-plugin, clasp, aubio, lilv, lv2, lvtk, ntk, raul, sratom, suil, ganv, ndn-cxx, ns-3, serd, sord, termbox, wxmupen64plus, pflask, blockhash, glmark2, weighttp, stp, ingen

The following builds were skipped because they don't evaluate on x86_64-linux: pythonPackages.pyexiv2, dropbox, jackaudio

Partial log (click to expand)
```
          ^
[6/6] cshlib: build/src/namebar.c.1.o build/src/preferences.c.1.o build/src/theme.c.1.o -> build/libnamebar.so
Waf: Leaving directory `/build/source/build'
'build' finished successfully (1.159s)
glibPreInstallPhase
installing
install flags: gsettingsschemadir=/nix/store/nd5293icsncz2w541628khwxncw51kdi-xfce4-namebar-plugin-0.3.1/share/gsettings-schemas/xfce4-namebar-plugin-0.3.1/glib-2.0/schemas/ install
No function gsettingsschemadir=/nix/store/nd5293icsncz2w541628khwxncw51kdi-xfce4-namebar-plugin-0.3.1/share/gsettings-schemas/xfce4-namebar-plugin-0.3.1/glib-2.0/schemas/ defined in /build/source/wscript
builder for '/nix/store/ckw4flhny613k744dzxck4ymh8zcqbdd-xfce4-namebar-plugin-0.3.1.drv' failed with exit code 1
error: build of '/nix/store/3m3d28j7qnmy22yzh8v6hhdxg0pb9h1b-swift-im-4.0.2.drv', '/nix/store/5rggrg2dqxs1qxdamrvnbzqif6dc5rp7-lvtk-1.2.0.drv', '/nix/store/6awx8k8h8h62zfapdya1ch493pd84vag-ardour-5.12.drv', '/nix/store/a74har80mwzjhfqmf56vybrh6lh7bkpq-mapnik-3.0.21.drv', '/nix/store/adi6plgjzhf5c7hg1gmycn2mq1s6yj1i-dxx-rebirth-0.59.100.drv', '/nix/store/ckw4flhny613k744dzxck4ymh8zcqbdd-xfce4-namebar-plugin-0.3.1.drv', '/nix/store/f8viv317lpn5gxbr8dhblnpsp91700xd-kupfer-319.drv', '/nix/store/hpqna13zf7gmsp7gpy4dby5ns9qa57za-xiphos-4.0.7.drv', '/nix/store/krqrahlafs5y4dr1m491c04zsjcpii88-xfce4-dockbarx-plugin-0.5-a2dcb66.drv', '/nix/store/njp4zx1kkymy7s732lql1n60b9f5f9zd-ams-lv2-1.2.1.drv', '/nix/store/xsawbi3bw02wmy4jgl2dv4y1lvfjzd7d-guitarix-0.37.3.drv', '/nix/store/ylql44xkzydxkax7rljnzyj0ql7mc5hr-hamster-time-tracker-1.04.drv' failed
```
