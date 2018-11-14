From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 14 Nov 2018 00:28:54 +0000
Message-ID: <50293.c438491380@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438491380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: unexpected build failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=60cfd34f-93ca-4be2-9a8f-868fba2e6fa8)

Attempted: jackmix, klick, mixxx, nova-filters, rhvoice, giv, mypaint, swift-im, bombono, mapnik, serf, pythonPackages.Nuitka, hammer, toluapp, btanks, dxx-rebirth, endless-sky, globulation2, fceux, gpsd, mongodb, mariadb, lprof, ams-lv2, ardour, fomp, guitarix, ingen, jalv, mda_lv2, non, patchage, hamster-time-tracker, kupfer, xiphos, xfce.xfce4-dockbarx-plugin, xfce.xfce4-namebar-plugin, clasp, aubio, lilv, lv2, lvtk, ntk, raul, sratom, suil, ganv, ndn-cxx, ns-3, serd, sord, termbox, wxmupen64plus, pflask, blockhash, glmark2, weighttp, stp, ingen

The following builds were skipped because they don't evaluate on aarch64-linux: pythonPackages.pyexiv2, godot, the-powder-toy, a2jmidid, dropbox, jackaudio

Partial log (click to expand)
```
Install file: "images/planet/rock18.png" as "/nix/store/4z3ql3j0jn6lhnk9mzk7wjqq9r4jdb6h-endless-sky-0.9.8/share/games/endless-sky/images/planet/rock18.png"
Install file: "images/planet/rock19.png" as "/nix/store/4z3ql3j0jn6lhnk9mzk7wjqq9r4jdb6h-endless-sky-0.9.8/share/games/endless-sky/images/planet/rock19.png"
Install file: "images/planet/rock2.png" as "/nix/store/4z3ql3j0jn6lhnk9mzk7wjqq9r4jdb6h-endless-sky-0.9.8/share/games/endless-sky/images/planet/rock2.png"
Install file: "images/planet/rock3.png" as "/nix/store/4z3ql3j0jn6lhnk9mzk7wjqq9r4jdb6h-endless-sky-0.9.8/share/games/endless-sky/images/planet/rock3.png"
Install file: "images/planet/rock4.png" as "/nix/store/4z3ql3j0jn6lhnk9mzk7wjqq9r4jdb6h-endless-sky-0.9.8/share/games/endless-sky/images/planet/rock4.png"
Install file: "images/planet/rock5.png" as "/nix/store/4z3ql3j0jn6lhnk9mzk7wjqq9r4jdb6h-endless-sky-0.9.8/share/games/endless-sky/images/planet/rock5.png"
Install file: "images/planet/rock6.png" as "/nix/store/4z3ql3j0jn6lhnk9mzk7wjqq9r4jdb6h-endless-sky-0.9.8/share/games/endless-sky/images/planet/rock6.png"
Install file: "images/planet/rock7.png" as "/nix/store/4z3ql3j0jn6lhnk9mzk7wjqq9r4jdb6h-endless-sky-0.9.8/share/games/endless-sky/images/planet/rock7.png"
Install file: "images/planet/rock8.png" as "/nix/store/4z3ql3j0jn6lhnk9mzk7wjqq9r4jdb6h-endless-sky-0.9.8/share/games/endless-sky/images/planet/rock8.png"
Install file: "images/planet/rock9.png" as "/nix/store/4z3ql3j0jn6lhnk9mzk7wjqq9r4jdb6h-endless-sky-0.9.8/share/games/endless-sky/images/planet/rock9.png"
```
