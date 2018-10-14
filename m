From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sun, 14 Oct 2018 19:54:50 +0000
Message-ID: <39125.c429656992@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-429656992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=0e78bd84-b6a2-468f-846b-f35f0e7ea50e)

Attempted: qgis

Partial log (click to expand)
```
 ^~~~~~~~~~~~~~~~~~~~~~~~
/build/qgis-2.18.22/src/gui/../core/qgis.h:507:32: warning: extra ';' [-Wpedantic]
   _Pragma("GCC diagnostic pop");
                                ^
/build/qgis-2.18.22/src/gui/../core/qgsexpression.h:1602:1: note: in expansion of macro 'Q_NOWARN_DEPRECATED_POP'
 Q_NOWARN_DEPRECATED_POP
 ^~~~~~~~~~~~~~~~~~~~~~~
[ 37%] Building CXX object src/gui/CMakeFiles/qgis_gui.dir/moc_qgsbrowsertreeview.cxx.o
building of '/nix/store/d972wfqv2splvm0c2syd19flm1m0z9y6-qgis-2.18.22.drv' timed out after 3600 seconds
error: build of '/nix/store/d972wfqv2splvm0c2syd19flm1m0z9y6-qgis-2.18.22.drv' failed
```
