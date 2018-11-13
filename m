From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 02:43:38 +0000
Message-ID: <50293.c438109244@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438109244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: unexpected build failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=467efba8-5d08-452e-9a26-11278741529e)

Attempted: jackmix, klick, mixxx, nova-filters, rhvoice, giv, mypaint, swift-im, bombono, mapnik, serf, pythonPackages.Nuitka, hammer, toluapp, btanks, dxx-rebirth, endless-sky, globulation2, fceux, gpsd, mongodb, mariadb, lprof, ams-lv2, ardour, fomp, guitarix, ingen, jalv, mda_lv2, non, patchage, hamster-time-tracker, kupfer, xiphos, xfce.xfce4-dockbarx-plugin, xfce.xfce4-namebar-plugin, clasp, aubio, lilv, lv2, lvtk, ntk, raul, sratom, suil, ganv, ndn-cxx, ns-3, serd, sord, termbox, wxmupen64plus, pflask, blockhash, glmark2, weighttp, stp, ingen

The following builds were skipped because they don't evaluate on aarch64-linux: pythonPackages.pyexiv2, godot, the-powder-toy, a2jmidid, dropbox, jackaudio

Partial log (click to expand)
```
In file included from ./boost/shared_ptr.hpp:17:0,
                 from ./boost/spirit/home/classic/utility/chset.hpp:13,
                 from ./boost/spirit/include/classic_chset.hpp:11,
                 from ./boost/archive/impl/basic_xml_grammar.hpp:59,
                 from libs/serialization/src/xml_wgrammar.cpp:18:
./boost/smart_ptr/shared_ptr.hpp:534:34: warning: 'template<class> class std::auto_ptr' is deprecated [-Wdeprecated-declarations]
     shared_ptr & operator=( std::auto_ptr<Y> && r )
                                  ^~~~~~~~
In file included from /nix/store/1jyb1xfb97wgmy0k3qwfa30vzbv646n6-gcc-7.3.0/include/c++/7.3.0/memory:80:0,
                 from ./boost/smart_ptr/scoped_ptr.hpp:21,
```
